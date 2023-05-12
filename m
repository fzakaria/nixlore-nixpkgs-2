From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3: add some modules
Date: Fri, 12 May 2023 16:05:21 +0000
Message-ID: <230370.rc1192554625@nixpkgs.nixlore.dev>
In-Reply-To: <230370.patch.8c4466cd3020@nixpkgs.nixlore.dev>
References: <230370@nixpkgs.nixlore.dev> <230370.patch.8c4466cd3020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230370#discussion_r1192554625
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/webdriver-manager/default.nix b/pkgs/development/python-modules/webdriver-manager/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    selenium
> +  ];
> +
> +  # Disabling tests since it requires network
> +  doCheck = false;
> +
> +  meta = {
> +    description = "A Python library that simplifies management of binary drivers for browsers";

add a changelog pattern

https://github.com/SergeyPirogov/webdriver_manager/releases/tag/v3.8.6
