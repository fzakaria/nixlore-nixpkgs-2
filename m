From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-containerregistry: 0.4.1 -> 0.6.0
Date: Wed, 29 Sep 2021 22:08:43 +0000
Message-ID: <139947.rc718918996@nixpkgs.nixlore.dev>
In-Reply-To: <139947.patch.31f0e8fb2eed@nixpkgs.nixlore.dev>
References: <139947@nixpkgs.nixlore.dev> <139947.patch.31f0e8fb2eed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139947#discussion_r718918996
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2871,6 +2871,8 @@ with pkgs;
>    go-chromecast = callPackage ../applications/video/go-chromecast { };
>  
>    go-containerregistry = callPackage ../development/tools/go-containerregistry { };
> +    crane = go-containerregistry.crane;
> +    gcrane = go-containerregistry.gcrane;

```suggestion
  inherit (go-containerregistry) crane gcrane;
```
