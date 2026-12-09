From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.devpi-*: updates & broken test
Date: Wed, 09 Dec 2026 19:17:48 +0000
Message-ID: <584100.rc4862229665@nixpkgs.nixlore.dev>
In-Reply-To: <584100.patch.c34f213738c1@nixpkgs.nixlore.dev>
References: <584100@nixpkgs.nixlore.dev> <584100.patch.c34f213738c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584100#discussion_r4862229665
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209191748.GUn4v6qjf7crCnf2fQNql5Wr6TFQgkwjdF6Rvqpfst8@z>

> diff --git a/pkgs/development/python-modules/devpi-ldap/default.nix b/pkgs/development/python-modules/devpi-ldap/default.nix
> @@ -21,14 +21,14 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "devpi";
>      repo = "devpi-ldap";
> -    rev = "5846e66a9206079c16321bd0f65c565ebe32be5f";
> -    hash = "sha256-2LpreWmG6WMRrc5L7ylSej5Ce6VhfNDAW2eoJ76D49o=";
> +    rev = "542db8a84ca4ee066b47c5266595b7a33b0d8a05";

```suggestion
    tag = finalAttrs.version;
```
