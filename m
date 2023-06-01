From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.techtheawesome.rust-yew: init at 0.2.2
Date: Thu, 01 Jun 2023 09:30:43 +0000
Message-ID: <235246.rc1212870282@nixpkgs.nixlore.dev>
In-Reply-To: <235246.patch.f96e1e36e616@nixpkgs.nixlore.dev>
References: <235246@nixpkgs.nixlore.dev> <235246.patch.f96e1e36e616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235246#discussion_r1212870282
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2903,6 +2903,22 @@ let
> [...]
> +          version = "0.2.2";
> +          sha256 = "sha256-t9DYY1fqW7M5F1pbIUtnnodxMzIzURew4RXT78djWMI=";
> +        };
> +        meta = {
> +          description = "Provides some html language features for yew html macro.";
> +          downloadPage = "https://marketplace.visualstudio.com/items?itemName=TechTheAwesome.rust-yew";
> +          homepage = "https://github.com/TechTheAwesome/code-yew-server";
> +          license = lib.licenses.gpl3;

`lib.licenses.gpl3` is deprecated, please use `gpl3Plus` or `gpl3Only` as appropriate.
