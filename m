From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add KiKit and dependencies
Date: Mon, 03 Apr 2023 12:10:56 +0000
Message-ID: <211829.rc1155876100@nixpkgs.nixlore.dev>
In-Reply-To: <211829.rc1132900470@nixpkgs.nixlore.dev>
References: <211829@nixpkgs.nixlore.dev> <211829.rc1132900470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211829#discussion_r1155876100
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/euclid3/default.nix b/pkgs/development/python-modules/euclid3/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    hash = "sha256-JbgnpXrb/Zo/qGJeQ6vD6Qf2HeYiND5+U4SC75tG/Qs=";
> +  };
> +
> +  pythonImportsCheck = [ pname ];
> +
> +  meta = with lib; {
> +    description = "2D and 3D vector, matrix, quaternion and geometry module";
> +    homepage = "https://pypi.org/project/euclid3/";

Do you mean I should add a comment about this? (the PyPI link works fine)
