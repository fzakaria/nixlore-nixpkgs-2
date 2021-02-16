From: "maraino" <maraino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Tue, 16 Feb 2021 23:13:01 +0000
Message-ID: <112322.rc577204694@nixpkgs.nixlore.dev>
In-Reply-To: <112322.rc576970803@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev> <112322.rc576970803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#discussion_r577204694
X-GitHub-Login: maraino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/step-ca/default.nix b/pkgs/tools/security/step-ca/default.nix
> @@ -2,30 +2,39 @@
> [...]
>  
> -  vendorSha256 = "0w0phyqymcg2h2jjasxmkf4ryn4y1bqahcy94rs738cqr5ifyfbg";
> +  vendorSha256 = "WDZhXxS7gqgmnZiafnJhw66EbhjPfL9AHvo3OtJI1D4=";
>  
>    nativeBuildInputs = [ pkg-config ];
>  
>    buildInputs =
>      lib.optional stdenv.isLinux (lib.getDev pcsclite)

`securityModuleSupport` as the HSM can also be implemented in software (it should only be used for testing purposes)
