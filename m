From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottles: init at 2.1.1
Date: Mon, 22 Feb 2021 00:33:00 +0000
Message-ID: <113825.rc579893536@nixpkgs.nixlore.dev>
In-Reply-To: <113825.patch.bd370455c85c@nixpkgs.nixlore.dev>
References: <113825@nixpkgs.nixlore.dev> <113825.patch.bd370455c85c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113825#discussion_r579893536
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "bottles";
> +  version = "2.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "bottlesdevs";
> +    repo = pname;
> +    rev = "b0b5a259d3bb5cff89cd6dd7e7be3e6fcf3c7776";

```suggestion
    rev = "v${version}";
```
