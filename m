From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dupeguru: 4.0.4 -> 4.1.1
Date: Tue, 28 Dec 2021 23:07:13 +0000
Message-ID: <120322.rc776099112@nixpkgs.nixlore.dev>
In-Reply-To: <120322.rc757833032@nixpkgs.nixlore.dev>
References: <120322@nixpkgs.nixlore.dev> <120322.rc757833032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120322#discussion_r776099112
X-GitHub-Login: SCOTT-HAMILTON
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

Fixed, we actually didn't.
