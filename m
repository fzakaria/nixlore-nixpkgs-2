From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xplugd: init at 1.4
Date: Sun, 25 Jul 2021 13:37:40 +0000
Message-ID: <131368.rc676147942@nixpkgs.nixlore.dev>
In-Reply-To: <131368.patch.3fe085cb14ea@nixpkgs.nixlore.dev>
References: <131368@nixpkgs.nixlore.dev> <131368.patch.3fe085cb14ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131368#discussion_r676147942
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28289,6 +28289,8 @@ in
>  
>    xpdf = libsForQt5.callPackage ../applications/misc/xpdf { };
>  
> +  xplugd = callPackage ../tools/X11/xplugd {};

```suggestion
  xplugd = callPackage ../tools/X11/xplugd { };
```
