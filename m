From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Fri, 01 Sep 2023 22:39:28 +0000
Message-ID: <251687.rc1313605424@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1306581086@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1306581086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1313605424
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,447 @@
> [...]
> +    add_header Permissions-Policy interest-cohort=();
> +
> +    # Enable SharedArrayBuffer in Firefox (for .xlsx export)
> +    add_header Cross-Origin-Resource-Policy cross-origin;
> +    add_header Cross-Origin-Embedder-Policy require-corp;
> +
> +    # Insert the path to your CryptPad repository root here
> +    root /var/lib/cryptpad;

Let's do small steps: let's get this somewhere and let's do follow up to stabilize further hardening, etc.
