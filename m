From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] miru: init at 3.11.6
Date: Sun, 20 Aug 2023 22:27:09 +0000
Message-ID: <238429.rc1299444332@nixpkgs.nixlore.dev>
In-Reply-To: <238429.patch.9082d9220469@nixpkgs.nixlore.dev>
References: <238429@nixpkgs.nixlore.dev> <238429.patch.9082d9220469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238429#discussion_r1299444332
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10233,6 +10233,8 @@ with pkgs;
>  
>    mirakurun = callPackage ../applications/video/mirakurun { };
>  
> +  miru = callPackage ../applications/video/miru { };

Is this a networking app, a video app, or both?
