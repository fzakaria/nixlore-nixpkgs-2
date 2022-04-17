From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] webkitgtk: disable hardware acceleration
Date: Sun, 17 Apr 2022 15:12:10 +0000
Message-ID: <169058.c1100897727@nixpkgs.nixlore.dev>
In-Reply-To: <169058@nixpkgs.nixlore.dev>
References: <169058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169058#issuecomment-1100897727
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't a patch like this be much more idiomatic?

True. I've updated the patch. I modified the `getenv` line earlier, because it seemed easier to review for people unfamiliar with C++.
