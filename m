From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.nocturne: init at unstable-2022-10-15
Date: Tue, 03 Jan 2023 21:28:28 +0000
Message-ID: <208847.rc1060969662@nixpkgs.nixlore.dev>
In-Reply-To: <208847.rc1060347500@nixpkgs.nixlore.dev>
References: <208847@nixpkgs.nixlore.dev> <208847.rc1060347500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208847#discussion_r1060969662
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nocturne/default.nix b/pkgs/development/python-modules/nocturne/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +, PyVirtualDisplay
> +, sfml
> +, substituteAll
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "nocturne";
> +  version = "unstable-2023-01-02";

good point!
