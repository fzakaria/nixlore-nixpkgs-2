From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postrunner: init at 1.0.5
Date: Thu, 18 Feb 2021 01:52:57 +0000
Message-ID: <113317.rc578070394@nixpkgs.nixlore.dev>
In-Reply-To: <113317.rc577248267@nixpkgs.nixlore.dev>
References: <113317@nixpkgs.nixlore.dev> <113317.rc577248267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113317#discussion_r578070394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/postrunner/default.nix b/pkgs/applications/misc/postrunner/default.nix
> @@ -0,0 +1,16 @@
> +{ lib, bundlerApp }:
> +
> +bundlerApp {
> +  pname = "postrunner";

you are right.
