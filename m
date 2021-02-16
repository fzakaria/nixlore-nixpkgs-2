From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Tue, 16 Feb 2021 18:38:26 +0000
Message-ID: <112322.rc577050993@nixpkgs.nixlore.dev>
In-Reply-To: <112322.rc576970803@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev> <112322.rc576970803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#discussion_r577050993
X-GitHub-Login: mohe2015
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

Thanks but as we run the tests I will keep it for now. I also don't know anything about our go infrastructure so I didn't manage to remove the support anyways. (Removing from `buildInputs` and disabling the tests wasn't enough)
