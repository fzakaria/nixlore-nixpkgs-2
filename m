From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doublecmd: init at 1.0.2
Date: Tue, 18 Jan 2022 10:17:29 +0000
Message-ID: <153228.rc786603238@nixpkgs.nixlore.dev>
In-Reply-To: <153228.patch.600a14b34a9c@nixpkgs.nixlore.dev>
References: <153228@nixpkgs.nixlore.dev> <153228.patch.600a14b34a9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153228#discussion_r786603238
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16221,6 +16221,8 @@ with pkgs;
>  
>    double-conversion = callPackage ../development/libraries/double-conversion { };
>  
> +  doublecmd = callPackage ../applications/misc/double-commander { };

```suggestion
  doublecmd-qt = callPackage ../applications/misc/double-commander { widgetset = "qt5"; };
  doublecmd-gtk = callPackage ../applications/misc/double-commander { widgetset = "gtk2"; };
  doublecmd = doublecmd-qt;
```
