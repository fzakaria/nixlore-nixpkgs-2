From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.noannoyance: init at unstable
Date: Sun, 17 Jan 2021 18:00:38 +0000
Message-ID: <109658.rc559216349@nixpkgs.nixlore.dev>
In-Reply-To: <109658.patch.3c4aebd618d9@nixpkgs.nixlore.dev>
References: <109658@nixpkgs.nixlore.dev> <109658.patch.3c4aebd618d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109658#discussion_r559216349
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/noannoyance/default.nix b/pkgs/desktops/gnome-3/extensions/noannoyance/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv
> +, lib
> +, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "noannoyance-unstable";
> +  version = "2021-01-17";

```suggestion
  pname = "noannoyance";
  version = "unstable-2021-01-17";
```
