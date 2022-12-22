From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.emborg: init at 1.34
Date: Thu, 22 Dec 2022 21:13:15 +0000
Message-ID: <207188.rc1055854658@nixpkgs.nixlore.dev>
In-Reply-To: <207188.patch.af1c088addbb@nixpkgs.nixlore.dev>
References: <207188@nixpkgs.nixlore.dev> <207188.patch.af1c088addbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207188#discussion_r1055854658
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parametrize-from-file/default.nix b/pkgs/development/python-modules/parametrize-from-file/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    pyyaml
> +    tidyexc
> +    toml
> +  ];
> +
> +  meta = with lib; {
> +    description = "Read unit test parameters from config files";
> +    homepage = "https://github.com/kalekundert/parametrize_from_file";

```suggestion
    homepage = "https://github.com/kalekundert/parametrize_from_file";
    changelog = "https://github.com/kalekundert/parametrize_from_file/blob/v${version}/CHANGELOG.md";
```
