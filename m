From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/photoprism: init module
Date: Fri, 13 Jan 2023 02:49:15 +0000
Message-ID: <207567.rc1068868713@nixpkgs.nixlore.dev>
In-Reply-To: <207567.patch.fb9e8b9bd4f5@nixpkgs.nixlore.dev>
References: <207567@nixpkgs.nixlore.dev> <207567.patch.fb9e8b9bd4f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207567#discussion_r1068868713
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
> @@ -0,0 +1,143 @@
> [...]
> +      description = lib.mdDoc "Web interface port.";
> +    };
> +
> +    originalsPath = lib.mkOption {
> +      type = lib.types.path;
> +      default = null;
> +      example = "/data/photos";
> +      description = lib.mdDoc "storage path of your original media files (photos and videos).";

```suggestion
      description = lib.mdDoc ''
        Storage path of your original media files (photos and videos).
      '';
```

The capitalization is required. The double quote indented multistring style is strongly recommended.
