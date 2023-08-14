From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fcitx5-sayura: init at 5.0.8
Date: Mon, 14 Aug 2023 09:38:39 +0000
Message-ID: <248318.rc1293235963@nixpkgs.nixlore.dev>
In-Reply-To: <248318.rc1293231485@nixpkgs.nixlore.dev>
References: <248318@nixpkgs.nixlore.dev> <248318.rc1293231485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248318#discussion_r1293235963
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fcitx5/default.nix b/nixos/tests/fcitx5/default.nix
> @@ -132,7 +141,7 @@ rec {
>  
>              ### Verify that file contents are as expected
>              file_content = machine.succeed("cat ${user.home}/fcitx_test.out")
> -            assert file_content == "☺一下한कか\n"
> +            assert file_content == "☺一下한कかග\n"

Ahh... Lemme rectify that
