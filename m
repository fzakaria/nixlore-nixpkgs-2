From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkedin-matrix: init at 0.5.1
Date: Mon, 23 Aug 2021 09:31:38 +0000
Message-ID: <134816.rc693813295@nixpkgs.nixlore.dev>
In-Reply-To: <134816.rc692322424@nixpkgs.nixlore.dev>
References: <134816@nixpkgs.nixlore.dev> <134816.rc692322424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134816#discussion_r693813295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/linkedin-matrix/default.nix b/pkgs/servers/linkedin-matrix/default.nix
> @@ -0,0 +1,57 @@
> +{ lib, python3, fetchFromGitLab }:
> +
> +with python3.pkgs;

Hmmm, I am not sure. Either is fine for me I guess.
