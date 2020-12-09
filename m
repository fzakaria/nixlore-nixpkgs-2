From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amsn: add alias
Date: Wed, 09 Dec 2020 19:44:39 +0000
Message-ID: <106478.rc539595829@nixpkgs.nixlore.dev>
In-Reply-To: <106478.patch.a6d2adf9c871@nixpkgs.nixlore.dev>
References: <106478@nixpkgs.nixlore.dev> <106478.patch.a6d2adf9c871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106478#discussion_r539595829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -44,6 +44,7 @@ mapAliases ({
>    aleth = throw "aleth (previously packaged as cpp_ethereum) has been removed; abandoned upstream."; # added 2020-11-30
>    amazon-glacier-cmd-interface = throw "amazon-glacier-cmd-interface has been removed due to it being unmaintained."; # added 2020-10-30
>    ammonite-repl = ammonite; # added 2017-05-02
> +  amsn = throw "amsn has been removed due to it being unmaintained."; # added 2020-12-09

```suggestion
  amsn = throw "amsn has been removed due to being unmaintained."; # added 2020-12-09
```

Not sure which one is correct.
