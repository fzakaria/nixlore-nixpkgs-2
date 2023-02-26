From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.4.5.62; carla: 2.5.1 -> 2.5.3
Date: Sun, 26 Feb 2023 23:23:13 +0000
Message-ID: <217424.rc1118172283@nixpkgs.nixlore.dev>
In-Reply-To: <217424.patch.410971fc3597@nixpkgs.nixlore.dev>
References: <217424@nixpkgs.nixlore.dev> <217424.patch.410971fc3597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217424#discussion_r1118172283
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
> @@ -46,31 +55,48 @@
> [...]
> +  # https://github.com/falktx/carla/tree/main/source/includes/clap, which is
> +  # only available on Carla unstable as of 2023-02-24.
> +  carla-unstable = carla.overrideAttrs (oldAttrs: rec {
> +    pname = "carla";
> +    version = "unstable-2023-02-24";
> +
> +    src = fetchFromGitHub {
> +      owner = "falktx";

```suggestion
      owner = "falkTX";
```
