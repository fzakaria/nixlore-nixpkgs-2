From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdlog: 1.8.5 -> 1.9.2
Date: Tue, 28 Sep 2021 09:07:27 +0000
Message-ID: <134609.rc717378355@nixpkgs.nixlore.dev>
In-Reply-To: <134609.patch.7321b0cb1f99@nixpkgs.nixlore.dev>
References: <134609@nixpkgs.nixlore.dev> <134609.patch.7321b0cb1f99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134609#discussion_r717378355
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4540,6 +4542,7 @@ with pkgs;
>  
>    vowpal-wabbit = callPackage ../applications/science/machine-learning/vowpal-wabbit {
>      boost = boost17x;
> +    fmt = fmt_8;

maybe just `propagatedBuilldInputs = [ fmt_8 ]` in `spdlog_1` instead of populating `fmt_8` so many times ?
