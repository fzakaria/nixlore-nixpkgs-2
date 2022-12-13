From: "wanderer" <wanderer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] etesync-dav: fix dependencies
Date: Tue, 13 Dec 2022 19:06:09 +0000
Message-ID: <205675.rc1047618322@nixpkgs.nixlore.dev>
In-Reply-To: <205675.patch.b8a839e5f60f@nixpkgs.nixlore.dev>
References: <205675@nixpkgs.nixlore.dev> <205675.patch.b8a839e5f60f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205675#discussion_r1047618322
X-GitHub-Login: wanderer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/etesync-dav/default.nix b/pkgs/applications/misc/etesync-dav/default.nix
> @@ -52,6 +37,8 @@ in python.pkgs.buildPythonApplication rec {
>      flask
>      flask-wtf
>      msgpack
> +    pysocks

i didn't need to pysocks for some reason
