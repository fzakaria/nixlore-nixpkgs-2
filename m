From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] routedns: init at 0.1.5
Date: Fri, 27 May 2022 16:23:29 +0000
Message-ID: <174446.rc883764053@nixpkgs.nixlore.dev>
In-Reply-To: <174446.patch.766a7195574d@nixpkgs.nixlore.dev>
References: <174446@nixpkgs.nixlore.dev> <174446.patch.766a7195574d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174446#discussion_r883764053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/routedns/default.nix b/pkgs/tools/networking/routedns/default.nix
> @@ -0,0 +1,29 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +,
> +}:

```suggestion
}:

```
