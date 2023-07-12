From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "irrd: init at 4.2.6"
Date: Wed, 12 Jul 2023 08:43:27 +0000
Message-ID: <242957.c1632097728@nixpkgs.nixlore.dev>
In-Reply-To: <242957@nixpkgs.nixlore.dev>
References: <242957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242957#issuecomment-1632097728
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm somewhat surprised because we use upstream lockfiles in all kinds of places (Npm/Yarn, Ruby, Go, Rust), so they seem to be generally accepted. Lines of code added to nixpkgs can be solved by an FOD fetcher.

This has also landed in the 23.05 release and is running in production setups.

Can you please also adjust the documentation to make this more clear? The documentation currently mentions poetry2nix in this section:

> Packages inside nixpkgs are written by hand. However many tools exist in
> community to help save time. No tool is preferred at the moment. 

Maybe make this a "**poetry2nix is not allowed inside nixpkgs**", since the current phrasing could be interpreted as "any of the listed tools can be used".
