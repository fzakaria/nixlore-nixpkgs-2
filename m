From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djenrandom: init at 1.0
Date: Thu, 10 Aug 2023 20:25:17 +0000
Message-ID: <245757.rc1290643349@nixpkgs.nixlore.dev>
In-Reply-To: <245757.patch.33c4d1eba0dc@nixpkgs.nixlore.dev>
References: <245757@nixpkgs.nixlore.dev> <245757.patch.33c4d1eba0dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245757#discussion_r1290643349
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/djenrandom/default.nix b/pkgs/tools/misc/djenrandom/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "djenrandom";
> +    rev = "${version}";
> +    sha256 = "sha256-r5UT8z8vvFZDffsl6CqBXuvBaZ/sl1WLxJi26CxkpAw=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp djenrandom $out/bin

nit:
```suggestion
    install -D djent $out/bin/djent
```
