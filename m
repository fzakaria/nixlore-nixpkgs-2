From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conduktor: init at 2.15.1
Date: Mon, 17 May 2021 17:27:56 +0000
Message-ID: <107642.rc633721462@nixpkgs.nixlore.dev>
In-Reply-To: <107642.patch.365db22b059d@nixpkgs.nixlore.dev>
References: <107642@nixpkgs.nixlore.dev> <107642.patch.365db22b059d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107642#discussion_r633721462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/conduktor/default.nix b/pkgs/applications/misc/conduktor/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    description = "Apache Kafka Desktop Client";
> +    longDescription = ''
> +      Conduktor is a GUI over the Kafka ecosystem, to make the development
> +      and management of Apache Kafka clusters as easy as possible.
> +    '';
> +    homepage = "https://www.conduktor.io/";
> +    changelog = "https://www.conduktor.io/changelog/#${version}";
> +    license = stdenv.lib.licenses.unfree;

```suggestion
    license = licenses.unfree;
```
