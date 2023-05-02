From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpuppr: init at 0.9.0
Date: Tue, 02 May 2023 02:25:26 +0000
Message-ID: <229281.rc1182028046@nixpkgs.nixlore.dev>
In-Reply-To: <229281.patch.5be920fe55b9@nixpkgs.nixlore.dev>
References: <229281@nixpkgs.nixlore.dev> <229281.patch.5be920fe55b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229281#discussion_r1182028046
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vpuppr/default.nix b/pkgs/applications/graphics/vpuppr/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "vpuppr";
> +  version = "0.9.0";
> +
> +  src = fetchzip {
> +    url = "https://github.com/virtual-puppet-project/vpuppr/releases/download/0.9.0/vpuppr_0.9.0_linux.zip";
> +    sha256 = "sha256-JKiVM1N/NOa5StqUG+BV7ZvNZmDfi5jNKaeWJLy/pTA=";

```suggestion
    hash = "sha256-JKiVM1N/NOa5StqUG+BV7ZvNZmDfi5jNKaeWJLy/pTA=";
```
