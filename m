From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: Add transformation matrix option
Date: Sat, 11 Sep 2021 12:39:31 +0000
Message-ID: <137336.rc706608471@nixpkgs.nixlore.dev>
In-Reply-To: <137336.patch.4598ff3bb844@nixpkgs.nixlore.dev>
References: <137336@nixpkgs.nixlore.dev> <137336.patch.4598ff3bb844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137336#discussion_r706608471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/hardware/libinput.nix b/nixos/modules/services/x11/hardware/libinput.nix
> @@ -163,6 +163,16 @@ let cfg = config.services.xserver.libinput;
> [...]
> +      transformationMatrix = mkOption {
> +        type = types.nullOr types.str;
> +        default = null;
> +        description =
> +          ''
> +            A  string  of  9 space-separated floating point numbers.  Sets the transformation matrix to
> +            the 3x3 matrix where the first row is (abc), the second row is (def) and the third row is (ghi).
> +          '';

```suggestion
        description = ''
          A  string  of  9 space-separated floating point numbers.  Sets the transformation matrix to
          the 3x3 matrix where the first row is (abc), the second row is (def) and the third row is (ghi).
        '';
```
