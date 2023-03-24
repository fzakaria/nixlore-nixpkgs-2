From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zf: init at 0.8.0
Date: Fri, 24 Mar 2023 21:50:50 +0000
Message-ID: <222580.rc1148088440@nixpkgs.nixlore.dev>
In-Reply-To: <222580.rc1147888112@nixpkgs.nixlore.dev>
References: <222580@nixpkgs.nixlore.dev> <222580.rc1147888112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222580#discussion_r1148088440
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zf/default.nix b/pkgs/tools/misc/zf/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    owner = "natecraddock";
> +    repo = pname;
> +    rev = "refs/tags/${version}";
> +    fetchSubmodules = true;
> +    hash = "sha256-MzlSU5x2lb6PJZ/iNAi2aebfuClBprlfHMIG/4OPmuc=";
> +  };
> +
> +  nativeBuildInputs = [zig];

done
