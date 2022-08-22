From: "jpetrucciani" <jpetrucciani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.radon: init at 5.1.0
Date: Mon, 22 Aug 2022 17:38:18 +0000
Message-ID: <187154.rc951720177@nixpkgs.nixlore.dev>
In-Reply-To: <187154.rc950054338@nixpkgs.nixlore.dev>
References: <187154@nixpkgs.nixlore.dev> <187154.rc950054338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187154#discussion_r951720177
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mando/default.nix b/pkgs/development/python-modules/mando/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    rev = "460c2ed296f04530a84d39c1e547b143f11b7580";
> +    sha256 = "sha256-Ge73kNrE5PeiFKy1lxOC3OS/0b5HWfGz95ZuLcMJCkI=";
> +  };
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +  disabledTests = [

good call! Done
