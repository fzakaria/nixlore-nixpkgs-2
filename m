From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] online-judge-verify-helper: init at 5.6.0
Date: Sat, 03 Dec 2022 08:07:36 +0000
Message-ID: <157294.rc1038747375@nixpkgs.nixlore.dev>
In-Reply-To: <157294.patch.86102dfe36af@nixpkgs.nixlore.dev>
References: <157294@nixpkgs.nixlore.dev> <157294.patch.86102dfe36af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157294#discussion_r1038747375
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/online-judge-verify-helper/default.nix b/pkgs/tools/misc/online-judge-verify-helper/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    toml
> +  ];
> +
> +  # Needs internet to run tests
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "a testing framework for snippet libraries used in competitive programming";

nit
```suggestion
    description = "A testing framework for snippet libraries used in competitive programming";
```
