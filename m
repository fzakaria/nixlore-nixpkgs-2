From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] t.py: init at 2020-04-11
Date: Tue, 22 Sep 2020 15:22:26 +0000
Message-ID: <98474.rc492825631@nixpkgs.nixlore.dev>
In-Reply-To: <98474.patch.78a9105d7532@nixpkgs.nixlore.dev>
References: <98474@nixpkgs.nixlore.dev> <98474.patch.78a9105d7532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98474#discussion_r492825631
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/t_py/default.nix b/pkgs/applications/misc/t_py/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, python3Packages, fetchFromGitHub }:
> +
> +python3Packages.buildPythonApplication {
> +  pname = "t.py";
> +  version = "2020-04-11";

```suggestion
  version = "unstable-2020-04-11";
```
