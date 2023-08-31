From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pycardano: init at 0.9.0
Date: Thu, 31 Aug 2023 15:12:37 +0000
Message-ID: <252483.rc1311790225@nixpkgs.nixlore.dev>
In-Reply-To: <252483.rc1311276778@nixpkgs.nixlore.dev>
References: <252483@nixpkgs.nixlore.dev> <252483.rc1311276778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252483#discussion_r1311790225
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycardano/default.nix b/pkgs/development/python-modules/pycardano/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  cose_0_9_dev8 = cose.overridePythonAttrs (old: rec {
> +    version = "0.9.dev8";
> +    src = (old.src.override {
> +      rev = "v${version}";
> +      hash = "sha256-/jwq2C2nvHInsgPG4jZCr+XsvlUJdYewAkasrUPVaHM=";
> +    });
> +    pythonImportsCheck = [ "cose" ];
> +  });

Yes it's issue with upstream, it cannot work with anything newer
