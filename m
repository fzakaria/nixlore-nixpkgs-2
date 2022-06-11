From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Sat, 11 Jun 2022 16:19:57 +0000
Message-ID: <173937.rc895042913@nixpkgs.nixlore.dev>
In-Reply-To: <173937.patch.49834aef6c3c@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.patch.49834aef6c3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r895042913
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/openvpn3.nix b/nixos/modules/programs/openvpn3.nix
> @@ -0,0 +1,33 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.programs.openvpn3;
> +in
> +{
> +  options.programs.openvpn3 = {
> +    enable = mkEnableOption "openvpn3 client";

```suggestion
    enable = mkEnableOption "the openvpn3 client";
```
> [`lib/options.nix`](https://github.com/nixos/nixpkgs/blob/294742618e5348c54b6eb2cbc77fa783699835de/lib/options.nix#L97)
> ```nix
>     description = "Whether to enable ${name}.";
> ```
