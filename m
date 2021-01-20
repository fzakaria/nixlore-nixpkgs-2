From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyoxisizer: init at 0.10.3
Date: Wed, 20 Jan 2021 15:24:58 +0000
Message-ID: <107175.rc561050704@nixpkgs.nixlore.dev>
In-Reply-To: <107175.rc559258972@nixpkgs.nixlore.dev>
References: <107175@nixpkgs.nixlore.dev> <107175.rc559258972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107175#discussion_r561050704
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pyoxidizer/default.nix b/pkgs/development/tools/pyoxidizer/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv
> +, pkgconfig
> +, python38

Please rather use python3.
