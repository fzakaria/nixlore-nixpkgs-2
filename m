From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udisks2: add option mountOnMedia
Date: Thu, 19 May 2022 01:05:20 +0000
Message-ID: <153098.rc876497331@nixpkgs.nixlore.dev>
In-Reply-To: <153098.patch.61219651fe0c@nixpkgs.nixlore.dev>
References: <153098@nixpkgs.nixlore.dev> <153098.patch.61219651fe0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153098#discussion_r876497331
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udisks2.nix b/nixos/modules/services/hardware/udisks2.nix
> @@ -28,6 +29,28 @@ in
>          '';
>        };
>  
> +      mountAtMedia = mkOption {

I think we should call this something different... but let's see how the conversation about `/media` vs `/run/media` goes.
