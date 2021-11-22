From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] yarn2nix: no sha1 for github tarballs
Date: Mon, 22 Nov 2021 21:42:19 +0000
Message-ID: <145203.c975944264@nixpkgs.nixlore.dev>
In-Reply-To: <145203@nixpkgs.nixlore.dev>
References: <145203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145203#issuecomment-975944264
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this is really applicable for the 21.05 release branch. #136922 fundamentally changes the way yarn2nix works for git(hub) dependencies to get a little better compatibility in IFD-mode, and this is just a fix to that change.
So I will not merge it, but I also don't bother if anyone else thinks it should be backported and does merge it.
