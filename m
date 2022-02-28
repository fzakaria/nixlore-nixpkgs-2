From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psst: init at 0.1.0
Date: Mon, 28 Feb 2022 13:46:26 +0000
Message-ID: <151479.rc815901711@nixpkgs.nixlore.dev>
In-Reply-To: <151479.patch.8547a003aab9@nixpkgs.nixlore.dev>
References: <151479@nixpkgs.nixlore.dev> <151479.patch.8547a003aab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151479#discussion_r815901711
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28523,6 +28523,8 @@ with pkgs;
>  
>    spotifywm = callPackage ../applications/audio/spotifywm { };
>  
> +  psst = callPackage ../applications/audio/psst/default.nix { };

```suggestion
  psst = callPackage ../applications/audio/psst { };
```
