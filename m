From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nanosaur2: init at 2.1.0, nanosaur: fix build
Date: Tue, 27 Dec 2022 07:29:25 +0000
Message-ID: <207881.rc1057491603@nixpkgs.nixlore.dev>
In-Reply-To: <207881.patch.7f7626fd759b@nixpkgs.nixlore.dev>
References: <207881@nixpkgs.nixlore.dev> <207881.patch.7f7626fd759b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207881#discussion_r1057491603
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nanosaur2/default.nix b/pkgs/games/nanosaur2/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    owner = "jorio";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-UY+fyn8BA/HfCd2LCj5cfGmQACKUICH6CDCW4q6YDkg=";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ cmake ];

```suggestion
  nativeBuildInputs = [
    cmake
    makeWrapper
  ];
```
