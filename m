From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freac: init 1.1.3
Date: Mon, 23 Nov 2020 17:50:16 +0000
Message-ID: <104690.rc528889487@nixpkgs.nixlore.dev>
In-Reply-To: <104690.patch.1080893ca75a@nixpkgs.nixlore.dev>
References: <104690@nixpkgs.nixlore.dev> <104690.patch.1080893ca75a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104690#discussion_r528889487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3971,6 +3973,8 @@ in
>      mkFranzDerivation = callPackage ../applications/networking/instant-messengers/franz/generic.nix { };
>    };
>  
> +  freac = callPackage ../applications/audio/freac { inherit boca smooth; };

```suggestion
  freac = callPackage ../applications/audio/freac { };
```
I don't think this is needed here but please test it.
