From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.scipy_1_3: drop
Date: Wed, 23 Jun 2021 09:16:19 +0000
Message-ID: <127842.rc656912933@nixpkgs.nixlore.dev>
In-Reply-To: <127842.patch.0a1695b0241b@nixpkgs.nixlore.dev>
References: <127842@nixpkgs.nixlore.dev> <127842.patch.0a1695b0241b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127842#discussion_r656912933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -2,7 +2,7 @@
>  , ensureNewerSourcesHook
>  , cmake, pkg-config
>  , which, git
> -, boost, python3Packages
> +, boost, python

Isn't this changing the python version?
