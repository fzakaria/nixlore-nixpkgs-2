From: "rgo3" <rgo3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-buildx: pass version to ldflags
Date: Mon, 13 Jun 2022 20:16:00 +0000
Message-ID: <177560.rc896097938@nixpkgs.nixlore.dev>
In-Reply-To: <177560.rc896088387@nixpkgs.nixlore.dev>
References: <177560@nixpkgs.nixlore.dev> <177560.rc896088387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177560#discussion_r896097938
X-GitHub-Login: rgo3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/buildx.nix b/pkgs/applications/virtualization/docker/buildx.nix
> @@ -3,6 +3,7 @@
>  buildGoModule rec {
>    pname = "docker-buildx";
>    version = "0.8.2";
> +  gitCommit = "6224def4dd2c3d347eee19db595348c50d7cb491";

No it's not. I haven't found a good way to get the commit sha in a better way. But I am fairly new to nix so maybe there is one? We could omit it if there isn't. It's somewhat redundant with fetchFromGitHub and the version.
