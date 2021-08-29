From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python Package set updates
Date: Sun, 29 Aug 2021 17:32:46 +0000
Message-ID: <135832.rc698046997@nixpkgs.nixlore.dev>
In-Reply-To: <135832@nixpkgs.nixlore.dev>
References: <135832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135832#discussion_r698046997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/python-packages.nix b/pkgs/tools/admin/azure-cli/python-packages.nix
> @@ -98,7 +99,7 @@ let
>            PYTHONPATH=$PWD:$PYTHONPATH HOME=$TMPDIR pytest \
>              --ignore=azure/cli/core/tests/test_profile.py \
>              --ignore=azure/cli/core/tests/test_generic_update.py \
> -            -k 'not metadata_url'
> +            -k 'not metadata_url and not test_send_raw_requests'

This could be converted to pytestCheckHook.
