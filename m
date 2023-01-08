From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.nocturne: init at unstable-2022-10-15
Date: Sun, 08 Jan 2023 20:16:42 +0000
Message-ID: <208847.rc1064196403@nixpkgs.nixlore.dev>
In-Reply-To: <208847.rc1064077136@nixpkgs.nixlore.dev>
References: <208847@nixpkgs.nixlore.dev> <208847.rc1064077136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208847#discussion_r1064196403
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nocturne/default.nix b/pkgs/development/python-modules/nocturne/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +, sfml
> +, substituteAll
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "nocturne";
> +  version = "unstable-2022-10-15";
> +  format = "setuptools";

AFAICT nocturne does not specify a minimum python version, so I'd like to keep this unspecified for now. We can always add a `disabled = pythonOlder "..."` if version issues come up in the future
