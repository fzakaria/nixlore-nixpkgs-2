From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octoprint.python.pkgs.octolapse: init at 0.4.1
Date: Sun, 05 Sep 2021 08:31:42 +0000
Message-ID: <136513.rc702388498@nixpkgs.nixlore.dev>
In-Reply-To: <136513@nixpkgs.nixlore.dev>
References: <136513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136513#discussion_r702388498
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/file_read_backwards/default.nix b/pkgs/development/python-modules/file_read_backwards/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, buildPythonPackage, fetchPypi, mock }:
> +
> +buildPythonPackage rec {
> +  pname = "file_read_backwards";

```suggestion
  pname = "file-read-backwards";
```

Naming should follow PEP 0503 -> https://nixos.org/manual/nixpkgs/unstable/#contributing
