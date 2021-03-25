From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jamulus: clarify gpl2Plus; update github owner
Date: Thu, 25 Mar 2021 08:27:08 +0000
Message-ID: <117558.rc601190687@nixpkgs.nixlore.dev>
In-Reply-To: <117558.patch.24fd330db61b@nixpkgs.nixlore.dev>
References: <117558@nixpkgs.nixlore.dev> <117558.patch.24fd330db61b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117558#discussion_r601190687
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamulus/default.nix b/pkgs/applications/audio/jamulus/default.nix
> @@ -20,7 +20,7 @@ mkDerivation rec {
>      description = "Enables musicians to perform real-time jam sessions over the internet";
>      longDescription = "You also need to enable JACK and should enable several real-time optimizations. See project website for details";
>      homepage = "https://github.com/corrados/jamulus/wiki";
> -    license = lib.licenses.gpl2; # linked in git repo, at least
> +    license = lib.licenses.gpl2Plus; # readme says gpl2; .cpp and .h source files also say "... or (at your option) any later"

```suggestion
    license = lib.licenses.gpl2Plus;
```
