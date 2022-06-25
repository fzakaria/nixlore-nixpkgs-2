From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openboardview: init at 9.0.3
Date: Sat, 25 Jun 2022 21:14:30 +0000
Message-ID: <179082.rc906724842@nixpkgs.nixlore.dev>
In-Reply-To: <179082.patch.0570ae054a7b@nixpkgs.nixlore.dev>
References: <179082@nixpkgs.nixlore.dev> <179082.patch.0570ae054a7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179082#discussion_r906724842
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/openboardview/default.nix b/pkgs/applications/science/electronics/openboardview/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "openboardview";
> +  version = "9.0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "OpenBoardView";
> +    repo = "OpenBoardView";
> +    rev = "${version}";

```suggestion
    rev = version;
```
