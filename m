From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.scipy_1_3: drop
Date: Wed, 23 Jun 2021 09:42:31 +0000
Message-ID: <127842.rc656932793@nixpkgs.nixlore.dev>
In-Reply-To: <127842.rc656912933@nixpkgs.nixlore.dev>
References: <127842@nixpkgs.nixlore.dev> <127842.rc656912933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127842#discussion_r656932793
X-GitHub-Login: dotlambda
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

No, this PR causes zero rebuilds. But this lead to an unused argument which I now removed.
