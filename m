From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-music-kontrollers: init
Date: Sun, 13 Mar 2022 20:05:09 +0000
Message-ID: <106822.rc825497196@nixpkgs.nixlore.dev>
In-Reply-To: <106822.patch.3de1c0516f8b@nixpkgs.nixlore.dev>
References: <106822@nixpkgs.nixlore.dev> <106822.patch.3de1c0516f8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106822#discussion_r825497196
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28065,6 +28065,20 @@ with pkgs;
>  
>    openjump = callPackage ../applications/misc/openjump { };
>  
> +  open-music-kontrollers = lib.recurseIntoAttrs {
> +    eteroj = callPackage ../applications/audio/open-music-kontrollers/eteroj.nix { };
> +    jit = callPackage ../applications/audio/open-music-kontrollers/jit.nix { };
> +    mephisto= callPackage ../applications/audio/open-music-kontrollers/mephisto.nix { };

```suggestion
    mephisto = callPackage ../applications/audio/open-music-kontrollers/mephisto.nix { };
```
