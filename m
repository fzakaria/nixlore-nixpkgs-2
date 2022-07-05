From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Tue, 05 Jul 2022 11:04:52 +0000
Message-ID: <177530.rc913671136@nixpkgs.nixlore.dev>
In-Reply-To: <177530.patch.8bb7e870dd3b@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev> <177530.patch.8bb7e870dd3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#discussion_r913671136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29327,6 +29327,8 @@ with pkgs;
>  
>    qutebrowser = libsForQt5.callPackage ../applications/networking/browsers/qutebrowser { };
>  
> +  qutebrowser-qt6 = qt6Packages.callPackage ../applications/networking/browsers/qutebrowser/qutebrowser-qt6.nix { };

```suggestion
  qutebrowser-qt6 = qt6Packages.callPackage ../applications/networking/browsers/qutebrowser/qt6.nix { };
```
