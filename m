From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xplugd: init at 1.4
Date: Sun, 25 Jul 2021 13:44:25 +0000
Message-ID: <131368.rc676148889@nixpkgs.nixlore.dev>
In-Reply-To: <131368.rc676147942@nixpkgs.nixlore.dev>
References: <131368@nixpkgs.nixlore.dev> <131368.rc676147942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131368#discussion_r676148889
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

By the way, have a read of the comment at the top:
```nix
/* The top-level package collection of nixpkgs.
 * It is sorted by categories corresponding to the folder names
 * in the /pkgs folder. Inside the categories packages are roughly
 * sorted by alphabet, but strict sorting has been long lost due
 * to merges. Please use the full-text search of your editor. ;)
 * Hint: ### starts category names.
 */
```
(The category part of it is very badly enforced though so I wouldn't worry about that)
