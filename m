From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ds_store: init at 1.3.0
Date: Sun, 10 Jan 2021 07:53:13 +0000
Message-ID: <108894.rc554527587@nixpkgs.nixlore.dev>
In-Reply-To: <108894.patch.7a3427ddef2f@nixpkgs.nixlore.dev>
References: <108894@nixpkgs.nixlore.dev> <108894.patch.7a3427ddef2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108894#discussion_r554527587
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1890,6 +1890,8 @@ in {
>  
>    dropbox = callPackage ../development/python-modules/dropbox { };
>  
> +  ds_store = callPackage ../development/python-modules/ds_store { };

Please normalize the attribute name. According to the [Python contributing guidelines](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines), package names within nix should follow [PEP 0503](https://www.python.org/dev/peps/pep-0503/#normalized-names).

```suggestion
  ds-store = callPackage ../development/python-modules/ds-store { };
```

The `pname` can remain as-is.
