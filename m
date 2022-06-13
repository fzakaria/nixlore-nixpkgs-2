From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-buildx: pass version to ldflags
Date: Mon, 13 Jun 2022 20:02:51 +0000
Message-ID: <177560.rc896088387@nixpkgs.nixlore.dev>
In-Reply-To: <177560.patch.c673e1ff023f@nixpkgs.nixlore.dev>
References: <177560@nixpkgs.nixlore.dev> <177560.patch.c673e1ff023f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177560#discussion_r896088387
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/buildx.nix b/pkgs/applications/virtualization/docker/buildx.nix
> @@ -3,6 +3,7 @@
>  buildGoModule rec {
>    pname = "docker-buildx";
>    version = "0.8.2";
> +  gitCommit = "6224def4dd2c3d347eee19db595348c50d7cb491";

Is this going to be automatically bumped? See: https://github.com/NixOS/nixpkgs/pull/167704/files.
