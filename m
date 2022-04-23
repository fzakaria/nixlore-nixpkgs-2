From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: 5.16 -> 5.17
Date: Sat, 23 Apr 2022 06:53:07 +0000
Message-ID: <165224.c1107400385@nixpkgs.nixlore.dev>
In-Reply-To: <165224@nixpkgs.nixlore.dev>
References: <165224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165224#issuecomment-1107400385
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I tested the build on my system (~3k packages) and against all the top-level attributes that mention linuxHeaders explicily.

There is still a change that there are non-toplevel attributes, like `python3Packages.<foo>`. But I hope it will be a vanishing minority.
