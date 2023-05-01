From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.ipyniivue: init at 1.0.2
Date: Mon, 01 May 2023 20:44:04 +0000
Message-ID: <229346.rc1181878319@nixpkgs.nixlore.dev>
In-Reply-To: <229346.rc1181868502@nixpkgs.nixlore.dev>
References: <229346@nixpkgs.nixlore.dev> <229346.rc1181868502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229346#discussion_r1181878319
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipyniivue/default.nix b/pkgs/development/python-modules/ipyniivue/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  propagatedBuildInputs = [ ipywidgets jupyter-ui-poll ];
> +
> +  nativeCheckImports = [ pytestCheckHook ];
> +  pythonImportsCheck = [ "ipyniivue" ];
> +
> +  meta = with lib; {
> +    description = "Show a nifti image in a webgl 2.0 canvas within a jupyter notebook cell";
> +    homepage = "https://github.com/niivue/ipyniivue";

Well, perhaps.
