From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yambar-hyprland-wses: init at 0.1.0
Date: Fri, 01 Sep 2023 02:51:14 +0000
Message-ID: <252319.rc1312477046@nixpkgs.nixlore.dev>
In-Reply-To: <252319.patch.97c5f6389997@nixpkgs.nixlore.dev>
References: <252319@nixpkgs.nixlore.dev> <252319.patch.97c5f6389997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252319#discussion_r1312477046
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/yambar-hyprland-wses/default.nix b/pkgs/applications/misc/yambar-hyprland-wses/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "yambar-hyprland-wses";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jonhoo";
> +    repo = pname;

```suggestion
    repo = "yambar-hyprland-wses";
```
Since `src.repo` and `pname` are semantically different, `repo = pname` is not recommended.
