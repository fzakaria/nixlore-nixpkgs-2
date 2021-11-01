From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backscrub: init at 0.3.0 (WIP)
Date: Mon, 01 Nov 2021 20:02:34 +0000
Message-ID: <144105.rc740493068@nixpkgs.nixlore.dev>
In-Reply-To: <144105.rc740203115@nixpkgs.nixlore.dev>
References: <144105@nixpkgs.nixlore.dev> <144105.rc740203115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144105#discussion_r740493068
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/backscrub/default.nix b/pkgs/applications/video/backscrub/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "backscrub";
> +  version = "0.3.0";
> +  src = fetchFromGitHub {
> +    repo = pname;
> +    owner = "floe";
> +    rev = "v${version}";
> +    sha256 = "sha256-ad5arFE8JdouWvrjCwYPO34X+sDixwGfQnEUA2FUV2s=";
> +    fetchSubmodules = true;

I can't. The version in nix does not have the CMakeFiles that the project is expecting.
