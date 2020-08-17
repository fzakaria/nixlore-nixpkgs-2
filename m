From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.rdflib-jsonld: init at 0.5.0
Date: Mon, 17 Aug 2020 19:32:11 +0000
Message-ID: <95711.rc471729661@nixpkgs.nixlore.dev>
In-Reply-To: <95711.patch.7b9f387daab1@nixpkgs.nixlore.dev>
References: <95711@nixpkgs.nixlore.dev> <95711.patch.7b9f387daab1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95711#discussion_r471729661
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4414,6 +4414,12 @@
> [...]
>      name = "Koral";
>    };
> +  koslambrou = {
> +    email = "koslambrou@gmail.com";
> +    github = "koslambrou";
> +    githubId = 2037002;
> +    name = "Konstantinos";
> +  };

Please make this into a separate commit:
```
maintainers: add <name>
```
