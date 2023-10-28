From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.complycube: init at 1.1.6
Date: Sat, 28 Oct 2023 15:01:56 +0000
Message-ID: <236895.rc1375267707@nixpkgs.nixlore.dev>
In-Reply-To: <236895.rc1375155831@nixpkgs.nixlore.dev>
References: <236895@nixpkgs.nixlore.dev> <236895.rc1375155831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236895#discussion_r1375267707
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/complycube/default.nix b/pkgs/development/python-modules/complycube/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, requests
> +, setuptools
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "complycube";
> +  version = "1.1.6";
> +  format = "wheel";

I'm not sure, they are just releasing the wheel
