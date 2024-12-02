From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verovio: init at 4.2.0
Date: Mon, 02 Dec 2024 07:01:50 +0000
Message-ID: <198613.rc1865321115@nixpkgs.nixlore.dev>
In-Reply-To: <198613.patch.fba0d7a64ff6@nixpkgs.nixlore.dev>
References: <198613@nixpkgs.nixlore.dev> <198613.patch.fba0d7a64ff6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198613#discussion_r1865321115
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/verovio/package.nix b/pkgs/by-name/ve/verovio/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  pname = "verovio";
> +  version = "4.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "rism-digital";
> +    repo = "verovio";
> +    rev = "version-${finalAttrs.version}";
> +    hash = "sha256-PjBtnt46pHV3rDlwltVxfUMlgNoZGnI9CfnFtk2/j3s=";

```suggestion
    hash = "sha256-x9YcDnYG4S0kwtXwXJo223yEIqSZPoZCbbpsM5Po04M=";
```
If possible, avoid leaveDotGit = true. Perhaps the git use in CMake can be patched out.
