From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aacgain: 1.9.0 -> 2.0.0
Date: Fri, 02 Dec 2022 20:34:21 +0000
Message-ID: <203130.rc1038511261@nixpkgs.nixlore.dev>
In-Reply-To: <203130.patch.c27f6444ac47@nixpkgs.nixlore.dev>
References: <203130@nixpkgs.nixlore.dev> <203130.patch.c27f6444ac47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203130#discussion_r1038511261
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aacgain/default.nix b/pkgs/applications/audio/aacgain/default.nix
> @@ -1,68 +1,36 @@
> [...]
> -    sha256 = "07hl432vsscqg01b6wr99qmsj4gbx0i02x4k565432y6zpfmaxm0";
> +  version = "2.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "dgilman";
> +    repo = pname;
> +    rev = version;
> +    fetchSubmodules = true;

We should have those libraries in nixpkgs https://github.com/dgilman/aacgain/blob/master/.gitmodules
