From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xplugd: init at 1.4
Date: Sun, 25 Jul 2021 19:32:24 +0000
Message-ID: <131368.rc676191965@nixpkgs.nixlore.dev>
In-Reply-To: <131368.rc676147942@nixpkgs.nixlore.dev>
References: <131368@nixpkgs.nixlore.dev> <131368.rc676147942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131368#discussion_r676191965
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

Yeah, I meant that they are in clusters but they aren't in the correct categories (i.e. the line with `### TOOLS`)
