From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dataclass-wizard: init at 0.22.2
Date: Fri, 11 Aug 2023 03:05:38 +0000
Message-ID: <247421.rc1290852082@nixpkgs.nixlore.dev>
In-Reply-To: <247421.patch.a8d80cd40876@nixpkgs.nixlore.dev>
References: <247421@nixpkgs.nixlore.dev> <247421.patch.a8d80cd40876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247421#discussion_r1290852082
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2427,6 +2427,8 @@ self: super: with self; {
>  
>    dataclasses-serialization = callPackage ../development/python-modules/dataclasses-serialization { };
>  
> +  dataclass-wizard = callPackage ../development/python-modules/dataclass-wizard { };

Sorry, this should be before `dataclasses-json`.
