From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.datasets: 1.1.2 -> 1.4.1
Date: Sun, 07 Mar 2021 07:04:41 +0000
Message-ID: <115237.rc588984215@nixpkgs.nixlore.dev>
In-Reply-To: <115237.rc588911933@nixpkgs.nixlore.dev>
References: <115237@nixpkgs.nixlore.dev> <115237.rc588911933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115237#discussion_r588984215
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datasets/default.nix b/pkgs/development/python-modules/datasets/default.nix
> @@ -3,6 +3,8 @@
>  , fetchFromGitHub
>  , dill
>  , filelock
> +, fsspec
> +, huggingface_hub

Ack, all fixed.
