From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.bpycv: init at 0.2.43
Date: Tue, 11 Jan 2022 16:45:10 +0000
Message-ID: <153896.rc782338568@nixpkgs.nixlore.dev>
In-Reply-To: <153896.patch.2913e23931dc@nixpkgs.nixlore.dev>
References: <153896@nixpkgs.nixlore.dev> <153896.patch.2913e23931dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153896#discussion_r782338568
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bpycv/default.nix b/pkgs/development/python-modules/bpycv/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +      rev = "6ce0e65c107d572011394da16ffdf851e988dbb4";
> +    };
> +    testScript = writeText "bpycv-test.py" ''
> +      # based on https://github.com/DIYer22/bpycv/blob/c576e01622d87eb3534f73bf1a5686bd2463de97/example/ycb_demo.py
> +      import bpy
> +      import bpycv
> +
> +      import os

Do you mind adding this as a separate file?

like `python-modules/bpycv/bpycv-test.py`
