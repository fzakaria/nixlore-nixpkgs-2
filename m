From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: add darwin support
Date: Tue, 12 Sep 2023 19:02:57 +0000
Message-ID: <254788.c1716265901@nixpkgs.nixlore.dev>
In-Reply-To: <254788@nixpkgs.nixlore.dev>
References: <254788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254788#issuecomment-1716265901
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

another thing that just occured to me (take this with a grain of salt though because I have no experience with Apple stuff whatsoever): if appimageTools also works on Darwin, it might be possible to just add in `aarch64-darwin` and `x86_64-darwin` to `meta.platforms` and have it working with no other tweaks.
