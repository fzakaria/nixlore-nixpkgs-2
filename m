From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lalrpop: init at 0.20.0
Date: Tue, 28 Feb 2023 20:09:13 +0000
Message-ID: <218844.rc1120712355@nixpkgs.nixlore.dev>
In-Reply-To: <218844.rc1120711555@nixpkgs.nixlore.dev>
References: <218844@nixpkgs.nixlore.dev> <218844.rc1120711555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218844#discussion_r1120712355
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/lalrpop/default.nix b/pkgs/development/tools/lalrpop/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    cargoCheckHook
> +  '';
> +
> +  meta = with lib; {
> +    description = "LR(1) parser generator for Rust";
> +    homepage = "https://github.com/lalrpop/lalrpop";
> +    changelog = "https://github.com/lalrpop/lalrpop/blob/${src.rev}/RELEASES.md";
> +    license = with licenses; [ asl20 mit ];

> Should both licenses be listed in case of dual licensed packages, or is there some special "OR" syntax?

All licenses should listed if possible
