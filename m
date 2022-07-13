From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warpd: init at 1.3.2
Date: Wed, 13 Jul 2022 16:34:48 +0000
Message-ID: <181300.rc920287823@nixpkgs.nixlore.dev>
In-Reply-To: <181300.patch.30508465d5aa@nixpkgs.nixlore.dev>
References: <181300@nixpkgs.nixlore.dev> <181300.patch.30508465d5aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181300#discussion_r920287823
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/warpd/default.nix b/pkgs/applications/misc/warpd/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "warpd";
> +  version = "1.3.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "rvaiya";
> +    repo = "warpd";
> +    rev = "e618c26b721919a97b0fa9da89501fda271ae53d";

```suggestion
    rev = "v${version}";
```
