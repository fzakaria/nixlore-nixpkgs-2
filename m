From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sigdigger: init at 0.3.0
Date: Fri, 07 Oct 2022 22:43:38 +0000
Message-ID: <195000.rc990537465@nixpkgs.nixlore.dev>
In-Reply-To: <195000.patch.b9e2097a7431@nixpkgs.nixlore.dev>
References: <195000@nixpkgs.nixlore.dev> <195000.patch.b9e2097a7431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195000#discussion_r990537465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21819,6 +21819,12 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) AppKit;
>    };
>  
> +  sigdigger = callPackage ../applications/radio/sigdigger {
> +    inherit (libsForQt5) qmake qtbase wrapQtAppsHook;
> +  };

```suggestion
  sigdigger = libsForQt5.callPackage ../applications/radio/sigdigger { };
```
