From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] etesync-dav: fix dependencies
Date: Sun, 15 Jan 2023 16:53:16 +0000
Message-ID: <205675.rc1070640546@nixpkgs.nixlore.dev>
In-Reply-To: <205675.patch.b8a839e5f60f@nixpkgs.nixlore.dev>
References: <205675@nixpkgs.nixlore.dev> <205675.patch.b8a839e5f60f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205675#discussion_r1070640546
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/etesync-dav/default.nix b/pkgs/applications/misc/etesync-dav/default.nix
> @@ -1,38 +1,23 @@
>  { lib
>  , stdenv
> -, python3
> +, python39

Is there any reason to use explicit python version?
