From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networkd: cannot use the option DNSDefaultRoute=
Date: Tue, 30 Jun 2020 08:03:39 +0000
Message-ID: <91761.c651625239@nixpkgs.nixlore.dev>
In-Reply-To: <91761@nixpkgs.nixlore.dev>
References: <91761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91761#issuecomment-651625239
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [#66703 (comment)](https://github.com/NixOS/nixpkgs/pull/66703#issuecomment-521865138)
> 
> If it was changed, it should be updated.

I can see that it was changed but why? `OriginalName` is not part of the `[Link]` section of the .link files but `Name`is. Actually @fooker and @Lassulus put `Name` back into it [later](https://github.com/NixOS/nixpkgs/commit/943508a7fa95ce6aa8f14a9a717881e436b3816e).

Can you confirm it is OK to revert the changes made in commit https://github.com/NixOS/nixpkgs/commit/aa251bbc3e39e19cb9a897793e66d6d3edb940d6?
