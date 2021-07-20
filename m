From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coreterminal: init at 4.2.0
Date: Tue, 20 Jul 2021 07:48:27 +0000
Message-ID: <130334.rc672888290@nixpkgs.nixlore.dev>
In-Reply-To: <130334.patch.ff1f9c11349d@nixpkgs.nixlore.dev>
References: <130334@nixpkgs.nixlore.dev> <130334.patch.ff1f9c11349d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130334#discussion_r672888290
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -929,6 +929,10 @@ in
>  
>    cool-retro-term = libsForQt5.callPackage ../applications/terminal-emulators/cool-retro-term { };
>  
> +  coreterminal = libsForQt5.callPackage ../applications/terminal-emulators/coreterminal {
> +    inherit(lxqt) qtermwidget;

```suggestion
    inherit (lxqt) qtermwidget;
```
