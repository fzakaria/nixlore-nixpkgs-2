From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nextcloud: Expose more config.php options via Nix module
Date: Wed, 11 May 2022 20:21:48 +0000
Message-ID: <171220.rc870714268@nixpkgs.nixlore.dev>
In-Reply-To: <171220.rc870568639@nixpkgs.nixlore.dev>
References: <171220@nixpkgs.nixlore.dev> <171220.rc870568639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171220#discussion_r870714268
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -268,7 +268,14 @@ in {
>      };
> 
> -    config = {
> +    config = let
> +      uiClashWarning = ''
> +        <warning>
> +          <para>Setting this option will prevent changing this via the
> +          Nextcloud UI, but it wil still appear editable in the UI.</para>

Fixed.
