From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos-render-docs: init, use for some manual rendering to docbook
Date: Thu, 26 Jan 2023 20:06:20 +0000
Message-ID: <212684.rc1088290437@nixpkgs.nixlore.dev>
In-Reply-To: <212684.patch.6829c6c33594@nixpkgs.nixlore.dev>
References: <212684@nixpkgs.nixlore.dev> <212684.patch.6829c6c33594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212684#discussion_r1088290437
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/default.nix b/pkgs/tools/nix/nixos-render-docs/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +in
> +
> +python.pkgs.buildPythonApplication {
> +  pname = "nixos-render-docs";
> +  version = "0.0";
> +  format = "pyproject";
> +
> +  src = ./src;

This being more of a project directory now, does it generate files that should be filtered and/or added to a local `.gitignore`?
