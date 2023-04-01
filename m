From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bin-paste: init at 2.0.0
Date: Sat, 01 Apr 2023 23:58:36 +0000
Message-ID: <165488.rc1155214847@nixpkgs.nixlore.dev>
In-Reply-To: <165488.patch.97cd0ec4a8d2@nixpkgs.nixlore.dev>
References: <165488@nixpkgs.nixlore.dev> <165488.patch.97cd0ec4a8d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165488#discussion_r1155214847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bin-paste.nix b/nixos/modules/services/web-apps/bin-paste.nix
> @@ -0,0 +1,70 @@
> [...]
> +      defaultText = "pkgs.bin-paste";
> +      description = "Which bin derivation to use";
> +      type = types.package;
> +    };
> +    maxPasteSize = mkOption {
> +      default = 32768;
> +      description = "Max allowed size of an individual paste";
> +      type = types.int;

```suggestion
      type = types.ints.positive;
```
