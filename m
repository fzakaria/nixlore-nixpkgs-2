From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygame-gui: init at 0.5.7
Date: Thu, 22 Jul 2021 01:09:53 +0000
Message-ID: <130328.rc674439929@nixpkgs.nixlore.dev>
In-Reply-To: <130328@nixpkgs.nixlore.dev>
References: <130328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130328#discussion_r674439929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygame_gui/default.nix b/pkgs/development/python-modules/pygame_gui/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "pygame_gui";
> +  version = "0.5.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "MyreMylar";
> +    repo = pname;

```suggestion
  pname = "pygame-gui";
  version = "0.5.7";

  src = fetchFromGitHub {
    owner = "MyreMylar";
    repo = "pygame_gui";
```
