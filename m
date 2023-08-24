From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] retool: init at unstable-2023-08-24
Date: Thu, 24 Aug 2023 11:02:37 +0000
Message-ID: <251042.rc1304160285@nixpkgs.nixlore.dev>
In-Reply-To: <251042.patch.510b8e62277d@nixpkgs.nixlore.dev>
References: <251042@nixpkgs.nixlore.dev> <251042.patch.510b8e62277d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251042#discussion_r1304160285
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/retool/default.nix b/pkgs/applications/misc/retool/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +, python3
> +, fetchFromGitHub
> +, qt6
> +}:
> +
> +python3.pkgs.buildPythonApplication {
> +  pname = "retool";
> +  version = "unstable-2023-08-24";

Using master branch since upstream merged my fixes.
