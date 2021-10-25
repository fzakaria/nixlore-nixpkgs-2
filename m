From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add webroots to ReadWritePaths
Date: Mon, 25 Oct 2021 17:34:06 +0000
Message-ID: <139311.rc735818353@nixpkgs.nixlore.dev>
In-Reply-To: <139311.rc720676622@nixpkgs.nixlore.dev>
References: <139311@nixpkgs.nixlore.dev> <139311.rc720676622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139311#discussion_r735818353
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -235,6 +243,7 @@ let
>  
>          StateDirectory = "acme/${cert}";
>  
> +        ReadWritePaths = commonServiceConfig.ReadWritePaths ++ webroots;

Sorry for being AWOL for so long. Indeed, I had pointed to the wrong line 😅 sorry for the confusion
