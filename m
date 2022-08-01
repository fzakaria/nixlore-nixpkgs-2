From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] instaloader: init at 4.9.2
Date: Mon, 01 Aug 2022 22:43:20 +0000
Message-ID: <180851.rc934973063@nixpkgs.nixlore.dev>
In-Reply-To: <180851.r1057933571@nixpkgs.nixlore.dev>
References: <180851@nixpkgs.nixlore.dev> <180851.r1057933571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180851#discussion_r934973063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/instaloader/default.nix b/pkgs/development/python-modules/instaloader/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    sphinx
> +  ];
> +
> +  propagatedBuildInputs = [
> +    requests
> +    sphinx
> +  ];
> +

```suggestion

  pythonImportsCheck = [ "instaloader" ];

```
