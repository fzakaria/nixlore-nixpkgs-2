From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flatbuffers: init at 1.12.0
Date: Sat, 14 Nov 2020 03:09:30 +0000
Message-ID: <103554.rc523367011@nixpkgs.nixlore.dev>
In-Reply-To: <103554.rc522932038@nixpkgs.nixlore.dev>
References: <103554@nixpkgs.nixlore.dev> <103554.rc522932038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103554#discussion_r523367011
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flatbuffers/default.nix b/pkgs/development/python-modules/flatbuffers/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +let
> +  flatbuf = pkgs.flatbuffers;
> +in buildPythonPackage rec {
> +  pname = "flatbuffers";
> +  version = flatbuf.version;
> +  src = flatbuf.src;
> +  sourceRoot = "source/python";
> +

Will fix once the top issue is investigated.
