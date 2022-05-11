From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pls: init at 4.0.3
Date: Wed, 11 May 2022 08:14:20 +0000
Message-ID: <171814.rc870004316@nixpkgs.nixlore.dev>
In-Reply-To: <171814.rc868063761@nixpkgs.nixlore.dev>
References: <171814@nixpkgs.nixlore.dev> <171814.rc868063761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171814#discussion_r870004316
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pls/default.nix b/pkgs/tools/misc/pls/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "0j0kiv5crbm5zbgpaa17755rf3iga78hnf7nbj001jziqkns580z";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    pyyaml
> +    rich
> +  ];
> +

Thank you! I didn't find the `format = "pyproject"` in the documentation before, so I didn't know that was possible.
