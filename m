From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.advantage_air: init at 0.2.1
Date: Wed, 30 Dec 2020 18:57:35 +0000
Message-ID: <107894.rc550294992@nixpkgs.nixlore.dev>
In-Reply-To: <107894.patch.3c80a19ccd8e@nixpkgs.nixlore.dev>
References: <107894@nixpkgs.nixlore.dev> <107894.patch.3c80a19ccd8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107894#discussion_r550294992
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -171,6 +171,8 @@ in {
>  
>    adguardhome= callPackage ../development/python-modules/adguardhome { };
>  
> +  advantage_air= callPackage ../development/python-modules/advantage_air { };

Please normalize the attribute name. According to the [python contributing guidelines](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines), package names within nix should follow [PEP 0503](https://www.python.org/dev/peps/pep-0503/#normalized-names)
```suggestion
  advantage-air= callPackage ../development/python-modules/advantage-air { };
```

the pname can remain as-is though.
