From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mgmt, nex: init at unstable
Date: Mon, 12 Dec 2022 13:43:00 +0000
Message-ID: <198963.rc1045843048@nixpkgs.nixlore.dev>
In-Reply-To: <198963.rc1033053137@nixpkgs.nixlore.dev>
References: <198963@nixpkgs.nixlore.dev> <198963.rc1033053137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198963#discussion_r1045843048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/mgmt/default.nix b/pkgs/applications/system/mgmt/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    owner = "purpleidea";
> +    repo = pname;
> +    rev = "d8820fa1855668d9e0f7a7829d9dd0d122b2c5a9";
> +    hash = "sha256-jurZvEtiaTjWeDkmCJDIFlTzR5EVglfoDxkFgOilo8s=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace Makefile --replace "/usr/bin/env " ""

Click on details on the ofborg checks next to the github actions or build the package locally
