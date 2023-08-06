From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrrtest: init at 2.1.0
Date: Sun, 06 Aug 2023 23:05:22 +0000
Message-ID: <247396.rc1285273311@nixpkgs.nixlore.dev>
In-Reply-To: <247396.patch.5308e6abeefb@nixpkgs.nixlore.dev>
References: <247396@nixpkgs.nixlore.dev> <247396.patch.5308e6abeefb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247396#discussion_r1285273311
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/vrrtest/default.nix b/pkgs/tools/video/vrrtest/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "vrrtest";
> +  version = "2.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Nixola";
> +    repo = "VRRTest";
> +    rev = "79bd724e24f551471a9f86513e3bd4f820ac1739";

```suggestion
    rev = "v${finalAttrs.version}";
```
