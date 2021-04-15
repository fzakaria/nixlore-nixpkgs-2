From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: add support for environment file(s)
Date: Thu, 15 Apr 2021 00:00:04 +0000
Message-ID: <119379.rc613659766@nixpkgs.nixlore.dev>
In-Reply-To: <119379.rc613177846@nixpkgs.nixlore.dev>
References: <119379@nixpkgs.nixlore.dev> <119379.rc613177846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119379#discussion_r613659766
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -59,6 +59,18 @@ let
>          '';
>          };
>  
> +        environmentFile = mkOption {
> +          type = with types; either path (listOf path);

@SuperSandro2000 has a good point that it is simple if you just stick to a list... though I will point out that this is your change and you're free to use your judgement on it. Either way is acceptable.
