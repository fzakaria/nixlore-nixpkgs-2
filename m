From: "akshatagarwl" <akshatagarwl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-criterion: init at 1.0.0
Date: Mon, 01 Mar 2021 10:08:44 +0000
Message-ID: <114728.rc584586665@nixpkgs.nixlore.dev>
In-Reply-To: <114728.rc584575283@nixpkgs.nixlore.dev>
References: <114728@nixpkgs.nixlore.dev> <114728.rc584575283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114728#discussion_r584586665
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-criterion/default.nix b/pkgs/development/tools/rust/cargo-criterion/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Cargo extension for running Criterion.rs benchmarks";
> +    homepage = "https://github.com/bheisler/cargo-criterion";
> +    license = with licenses; [
> +      asl20 # or
> +      mit
> +    ];

Done!
