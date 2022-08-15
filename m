From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dinghy: init at 0.13.2
Date: Mon, 15 Aug 2022 21:32:47 +0000
Message-ID: <186763.rc946146800@nixpkgs.nixlore.dev>
In-Reply-To: <186763.patch.cc36db72d439@nixpkgs.nixlore.dev>
References: <186763@nixpkgs.nixlore.dev> <186763.patch.cc36db72d439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186763#discussion_r946146800
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dinghy/default.nix b/pkgs/development/python-modules/dinghy/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  checkInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "dinghy.cli" ];
> +
> +  meta = with lib; {
> +    description = "Dinghy daily digest tool";

Putting the word "github" in here would make it clearer for the uninitiated.
