From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.devpi-*: updates & broken test
Date: Wed, 09 Dec 2026 20:26:44 +0000
Message-ID: <584100.rc4863114706@nixpkgs.nixlore.dev>
In-Reply-To: <584100.patch.b127e4a90863@nixpkgs.nixlore.dev>
References: <584100@nixpkgs.nixlore.dev> <584100.patch.b127e4a90863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584100#discussion_r4863114706
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209202644.7ky8d18xPf-Hf9nLzb9Ihptc4JaqceLxvEzY9PP-Yyk@z>

> diff --git a/pkgs/development/python-modules/devpi-ldap/default.nix b/pkgs/development/python-modules/devpi-ldap/default.nix
> @@ -21,14 +21,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "devpi";
>      repo = "devpi-ldap";
> -    rev = "5846e66a9206079c16321bd0f65c565ebe32be5f";
> -    hash = "sha256-2LpreWmG6WMRrc5L7ylSej5Ce6VhfNDAW2eoJ76D49o=";
> +    tag = finalAttrs.version;
>    };

The new hash is missing
