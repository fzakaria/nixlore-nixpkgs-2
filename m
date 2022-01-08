From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.bpycv: init at 0.2.43
Date: Sat, 08 Jan 2022 17:24:46 +0000
Message-ID: <153896.rc780688235@nixpkgs.nixlore.dev>
In-Reply-To: <153896.patch.2913e23931dc@nixpkgs.nixlore.dev>
References: <153896@nixpkgs.nixlore.dev> <153896.patch.2913e23931dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153896#discussion_r780688235
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bpycv/default.nix b/pkgs/development/python-modules/bpycv/default.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +      dataset_dir = "./dataset"
> +      result.save(dataset_dir=dataset_dir, fname="0", save_blend=True)
> +      print(f'Save to "{dataset_dir}"')
> +      print(f'Open "{dataset_dir}/vis/" to see visualize result.')
> +    '';
> +  in ''
> +    TEMPDIR=`mktemp -d`

```suggestion
    TEMPDIR=$(mktemp -d)
```
