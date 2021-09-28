From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viddy: init at 0.2.1
Date: Tue, 28 Sep 2021 02:34:24 +0000
Message-ID: <137833.rc717176941@nixpkgs.nixlore.dev>
In-Reply-To: <137833.patch.50e10fe084d4@nixpkgs.nixlore.dev>
References: <137833@nixpkgs.nixlore.dev> <137833.patch.50e10fe084d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137833#discussion_r717176941
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/viddy/default.nix b/pkgs/tools/misc/viddy/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +buildGoModule rec {
> +  pname = "viddy";
> +  version = "0.2.1";

0.3.1 is out, could you make an update?
