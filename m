From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdm: init at 1.12.6
Date: Wed, 19 Jan 2022 13:44:58 +0000
Message-ID: <155390.rc787758237@nixpkgs.nixlore.dev>
In-Reply-To: <155390.rc787741704@nixpkgs.nixlore.dev>
References: <155390@nixpkgs.nixlore.dev> <155390.rc787741704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155390#discussion_r787758237
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/pdm/default.nix b/pkgs/tools/package-management/pdm/default.nix
> @@ -0,0 +1,187 @@
> [...]
> +    pytest-mock
> +  ];
> +
> +  preCheck = "HOME=$TMPDIR";
> +
> +  disabledTests = [
> +    # these may eventually succeed but are incredibly slow due to contacting
> +    # the internet

https://github.com/pdm-project/pdm/issues/858
