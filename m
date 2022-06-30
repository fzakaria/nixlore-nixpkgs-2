From: "rgo3" <rgo3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-buildx: pass version to ldflags
Date: Thu, 30 Jun 2022 13:23:07 +0000
Message-ID: <177560.rc911022022@nixpkgs.nixlore.dev>
In-Reply-To: <177560.rc896088387@nixpkgs.nixlore.dev>
References: <177560@nixpkgs.nixlore.dev> <177560.rc896088387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177560#discussion_r911022022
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

I removed the hardcoded `gitCommit` field, just showing the release version would already be an improvement for me (and hopefully others). This way there shouldn't be any issues with automatic upgrades.
