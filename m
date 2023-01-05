From: "Unkn0wnCat" <Unkn0wnCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] map-machine: init at unstable-2022-10-26
Date: Thu, 05 Jan 2023 14:05:31 +0000
Message-ID: <198459.rc1062508439@nixpkgs.nixlore.dev>
In-Reply-To: <198459.rc1062479242@nixpkgs.nixlore.dev>
References: <198459@nixpkgs.nixlore.dev> <198459.rc1062479242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198459#discussion_r1062508439
X-GitHub-Login: Unkn0wnCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/portolan/default.nix b/pkgs/development/python-modules/portolan/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +, isPy3k
> +, fetchFromGitHub
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "portolan";
> +  version = "1.0.1";
> +  disabled = !isPy3k;

Staged, will push as soon as everything is ready.
