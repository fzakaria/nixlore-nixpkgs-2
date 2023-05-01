From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.ipyniivue: init at 1.0.2
Date: Mon, 01 May 2023 20:34:38 +0000
Message-ID: <229346.rc1181871455@nixpkgs.nixlore.dev>
In-Reply-To: <229346.patch.57cc5abf4afb@nixpkgs.nixlore.dev>
References: <229346@nixpkgs.nixlore.dev> <229346.patch.57cc5abf4afb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229346#discussion_r1181871455
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-ui-poll/default.nix b/pkgs/development/python-modules/jupyter-ui-poll/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  doCheck = false;  # no tests in package :(
> +  pythonImportsCheck = [ "jupyter_ui_poll" ];
> +
> +  meta = with lib; {
> +    description = "Block jupyter cell execution while interacting with widgets";
> +    homepage = "https://github.com/Kirill888/jupyter-ui-poll";

```suggestion
    homepage = "https://github.com/Kirill888/jupyter-ui-poll";
    changelog = "https://github.com/Kirill888/jupyter-ui-poll/releases/tag/v${version}";
```
