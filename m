From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/misc: add VARIANT_ID for enriching /etc/os-release
Date: Wed, 04 Jan 2023 18:11:07 +0000
Message-ID: <209064.rc1061759070@nixpkgs.nixlore.dev>
In-Reply-To: <209064.rc1061758131@nixpkgs.nixlore.dev>
References: <209064@nixpkgs.nixlore.dev> <209064.rc1061758131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209064#discussion_r1061759070
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -28,6 +28,8 @@ let
>      DOCUMENTATION_URL = "https://nixos.org/learn.html";
>      SUPPORT_URL = "https://nixos.org/community.html";
>      BUG_REPORT_URL = "https://github.com/NixOS/nixpkgs/issues";
> +  } // lib.optionalAttrs (cfg.variant_id == null) {

:)
