From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dupeguru: 4.0.4 -> 4.1.1
Date: Sun, 28 Nov 2021 02:18:30 +0000
Message-ID: <120322.rc757833032@nixpkgs.nixlore.dev>
In-Reply-To: <120322.patch.377aca0b1b53@nixpkgs.nixlore.dev>
References: <120322@nixpkgs.nixlore.dev> <120322.patch.377aca0b1b53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120322#discussion_r757833032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dupeguru/default.nix b/pkgs/applications/misc/dupeguru/default.nix
> @@ -58,14 +59,28 @@ python3Packages.buildPythonApplication rec {
> [...]
> +  doCheck = true;
> +
> +  checkInputs = [
> +    pytestCheckHook
> +    distro
> +    pytest
> +    send2trash
> +    tox

Do we really need tox? Did you try without?
