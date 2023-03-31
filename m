From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.mmcv: init at 1.7.1
Date: Fri, 31 Mar 2023 21:13:17 +0000
Message-ID: <219815.rc1154898685@nixpkgs.nixlore.dev>
In-Reply-To: <219815.rc1145927471@nixpkgs.nixlore.dev>
References: <219815@nixpkgs.nixlore.dev> <219815.rc1145927471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219815#discussion_r1154898685
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mmcv/default.nix b/pkgs/development/python-modules/mmcv/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +           --ignore=tests/test_fileclient.py \
> +           --ignore=tests/test_load_model_zoo.py \
> +           --ignore=tests/test_runner/test_checkpoint.py \
> +           --ignore=tests/test_video/test_processing.py \
> +           --ignore=tests/test_utils/test_hub.py \
> +           --ignore=tests/test_video/test_reader.py
> +  '';
> +  nativeCheckInputs = [ pytest ];

`pytestCheckHook`
