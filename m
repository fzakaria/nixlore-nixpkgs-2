From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CHOWTapeModel: init at unstable-2020-12-12
Date: Mon, 18 Jan 2021 19:39:51 +0000
Message-ID: <106746.rc559765952@nixpkgs.nixlore.dev>
In-Reply-To: <106746.patch.8777af68234e@nixpkgs.nixlore.dev>
References: <106746@nixpkgs.nixlore.dev> <106746.patch.8777af68234e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106746#discussion_r559765952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/CHOWTapeModel/default.nix b/pkgs/applications/audio/CHOWTapeModel/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    sha256 = "09nq8x2dwabncbp039dqm1brzcz55zg9kpxd4p5348xlaz5m4661";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [
> +    pkgconfig
> +  ];
> +  buildInputs = [

```suggestion
    pkg-config
  ];

  buildInputs = [
```
