From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvb_apps: remove (broken since 2018)
Date: Tue, 03 Nov 2020 10:25:06 +0000
Message-ID: <102422.rc516561946@nixpkgs.nixlore.dev>
In-Reply-To: <102422.patch.516f48a84c66@nixpkgs.nixlore.dev>
References: <102422@nixpkgs.nixlore.dev> <102422.patch.516f48a84c66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102422#discussion_r516561946
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20485,8 +20485,6 @@ in
>  
>    denemo = callPackage ../applications/audio/denemo { };
>  
> -  dvb_apps  = callPackage ../applications/video/dvb-apps { };

Could you please add this attribute to `aliases.nix`?
