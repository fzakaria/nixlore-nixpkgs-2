From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.29.2 -> 0.30.0
Date: Wed, 20 Sep 2023 08:42:49 +0000
Message-ID: <256072.rc1331256677@nixpkgs.nixlore.dev>
In-Reply-To: <256072.rc1330910670@nixpkgs.nixlore.dev>
References: <256072@nixpkgs.nixlore.dev> <256072.rc1330910670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256072#discussion_r1331256677
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -156,6 +157,7 @@ buildPythonApplication rec {
>      substituteInPlace kitty_tests/file_transmission.py \
>        --replace test_file_get dont_test_file_get \
>        --replace test_path_mapping_receive dont_test_path_mapping_receive
> +      --replace test_transfer_send

fixed in https://github.com/NixOS/nixpkgs/pull/256072/commits/d13268ac8ae7e53cb7448eaf8f1538353c4481f4
