From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix breaking change in lv2 1.18.0
Date: Sun, 07 Jun 2020 16:05:36 +0000
Message-ID: <89545.rc436377811@nixpkgs.nixlore.dev>
In-Reply-To: <89545.patch.30e7c21e994f@nixpkgs.nixlore.dev>
References: <89545@nixpkgs.nixlore.dev> <89545.patch.30e7c21e994f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89545#discussion_r436377811
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/infamousPlugins/default.nix b/pkgs/applications/audio/infamousPlugins/default.nix
> @@ -2,13 +2,14 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "ssj71";
>      repo = "infamousPlugins";
> -    rev = "v${version}";
> -    sha256 = "1r72agk5nxf5k0mghcc2j90z43j5d9i7rqjmf49jfyqnd443isip";
> +    rev = "4c7275b1fa8ea3296446421cbd29ec2df66588c0";
> +    sha256 = "0l5f39cjcyfkh20zi2d9h7bdy43wz4qyirhj6xc0fcq2r537461r";
>    };

Is it not sufficient to add `https://github.com/ssj71/infamousPlugins/commit/06dd967b4736ea886dc1dc07f882cb1563961582.patch` to `patches` using `fetchpatch`?
