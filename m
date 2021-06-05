From: "nicbk" <nicbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veikk-linux-driver-gui: init at 2.0
Date: Sat, 05 Jun 2021 23:50:16 +0000
Message-ID: <125859.rc646050063@nixpkgs.nixlore.dev>
In-Reply-To: <125859.rc646045612@nixpkgs.nixlore.dev>
References: <125859@nixpkgs.nixlore.dev> <125859.rc646045612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125859#discussion_r646050063
X-GitHub-Login: nicbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31806,4 +31806,9 @@ in
>    zthrottle = callPackage ../tools/misc/zthrottle { };
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +
> +  veikk-linux-driver-gui = callPackage ../os-specific/linux/veikk/gui {

Moved into pkgs/tools/misc/
