From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator-qt6: init at 9.0.2
Date: Fri, 31 Mar 2023 09:29:34 +0000
Message-ID: <223216.rc1154250040@nixpkgs.nixlore.dev>
In-Reply-To: <223216.patch.d20c12ec43f2@nixpkgs.nixlore.dev>
References: <223216@nixpkgs.nixlore.dev> <223216.patch.d20c12ec43f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223216#discussion_r1154250040
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18656,6 +18656,12 @@ with pkgs;
>      inherit (linuxPackages) perf;
>    };
>  
> +  qtcreator_qt6 = qt6Packages.callPackage ../development/tools/qtcreator/qt6.nix {

```suggestion
  qtcreator-qt6 = qt6Packages.callPackage ../development/tools/qtcreator/qt6.nix {
```
