From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: explicitly enable RAS
Date: Tue, 24 Nov 2020 18:19:26 +0000
Message-ID: <104760.rc529785469@nixpkgs.nixlore.dev>
In-Reply-To: <104760.rc529760009@nixpkgs.nixlore.dev>
References: <104760@nixpkgs.nixlore.dev> <104760.rc529760009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104760#discussion_r529785469
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -775,6 +775,8 @@ let
>        X86_CHECK_BIOS_CORRUPTION = yes;
>        X86_MCE                   = yes;
>  
> +      RAS = yes;

Sure I suppose I can do that, though it might be more natural to explicitly enable EDAC as well (as building that really is the intent here, even though the current change is sufficient).
