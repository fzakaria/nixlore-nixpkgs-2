From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Osmscout server
Date: Mon, 01 Mar 2021 14:29:19 +0000
Message-ID: <108354.rc584754669@nixpkgs.nixlore.dev>
In-Reply-To: <108354.patch.e3c1b424a4fd@nixpkgs.nixlore.dev>
References: <108354@nixpkgs.nixlore.dev> <108354.patch.e3c1b424a4fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108354#discussion_r584754669
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/valhalla/default.nix b/pkgs/development/libraries/valhalla/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "3.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "valhalla";
> +    repo = "valhalla";
> +    rev = version;
> +    sha256 = "04vxvzy6hnhdvb9lh1p5vqzzi2drv0g4l2gnbdp44glipbzgd4dr";
> +    fetchSubmodules = true;

We should de-vendor as much as possible like libosmium, protozero or rapidjson.
