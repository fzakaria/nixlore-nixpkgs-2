From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.29.2 -> 0.30.0
Date: Wed, 20 Sep 2023 02:55:19 +0000
Message-ID: <256072.rc1330910670@nixpkgs.nixlore.dev>
In-Reply-To: <256072.patch.d13268ac8ae7@nixpkgs.nixlore.dev>
References: <256072@nixpkgs.nixlore.dev> <256072.patch.d13268ac8ae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256072#discussion_r1330910670
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -156,6 +157,7 @@ buildPythonApplication rec {
>      substituteInPlace kitty_tests/file_transmission.py \
>        --replace test_file_get dont_test_file_get \
>        --replace test_path_mapping_receive dont_test_path_mapping_receive
> +      --replace test_transfer_send

```suggestion
      --replace test_path_mapping_receive dont_test_path_mapping_receive \
      --replace test_transfer_send dont_test_transfer_send
```

needs \ to continue the line and replace needs an arg for what you are replacing the string *with*
