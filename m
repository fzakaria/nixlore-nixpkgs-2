From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gphotos-sync: init at 2.14.2
Date: Tue, 23 Mar 2021 02:50:42 +0000
Message-ID: <116570.rc599222316@nixpkgs.nixlore.dev>
In-Reply-To: <116570.rc598353963@nixpkgs.nixlore.dev>
References: <116570@nixpkgs.nixlore.dev> <116570.rc598353963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116570#discussion_r599222316
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/gphotos-sync/default.nix b/pkgs/tools/backup/gphotos-sync/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    appdirs
> +    attrs
> +    exif
> +    psutil
> +    pyyaml
> +    requests_oauthlib
> +  ];
> +  pythonImportsCheck = [ "gphotos" ];

Yup, redone to use the full source and run tests. Most of the tests had to be skipped, though, since they assume internet access. See my comment below for the details.
