From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Tue, 19 Apr 2022 19:53:29 +0000
Message-ID: <169296.rc853434787@nixpkgs.nixlore.dev>
In-Reply-To: <169296.patch.33775ec9a217@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev> <169296.patch.33775ec9a217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r853434787
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29624,7 +29649,7 @@ with pkgs;
>  
>    taskopen = callPackage ../applications/misc/taskopen { };
>  
> -  tdesktop = libsForQt5.callPackage ../applications/networking/instant-messengers/telegram/tdesktop {
> +  tdesktop = libsForQt6.callPackage ../applications/networking/instant-messengers/telegram/tdesktop {

```suggestion
  tdesktop = qt6Packages.callPackage ../applications/networking/instant-messengers/telegram/tdesktop {
```
