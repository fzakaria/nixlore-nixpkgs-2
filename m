From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wofi-emoji: init at unstable-2021-05-24
Date: Sat, 17 Jul 2021 19:24:57 +0000
Message-ID: <130260.rc671734347@nixpkgs.nixlore.dev>
In-Reply-To: <130260.patch.dec3698feb40@nixpkgs.nixlore.dev>
References: <130260@nixpkgs.nixlore.dev> <130260.patch.dec3698feb40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130260#discussion_r671734347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wofi-emoji/default.nix b/pkgs/applications/misc/wofi-emoji/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    sha256 = "sha256-Tn0vba129LPlX+MRcCBA9qp2MU1ek1jYzVCqoNxCL/w=";
> +    rev = "v4.0.0.rc2";
> +  };
> +  meta = with lib; {
> +   license = licenses.mit;
> +  };
> +
> +in stdenv.mkDerivation rec {

```suggestion

in stdenv.mkDerivation rec {
```
