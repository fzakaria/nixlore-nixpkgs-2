From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Thu, 16 Sep 2021 18:53:30 +0000
Message-ID: <137939.rc710390340@nixpkgs.nixlore.dev>
In-Reply-To: <137939.r756663346@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev> <137939.r756663346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#discussion_r710390340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/v4_4.nix b/pkgs/servers/nosql/mongodb/v4_4.nix
> @@ -0,0 +1,18 @@
> [...]
> +
> +let
> +  buildMongoDB = callPackage ./mongodb.nix {
> +    inherit sasl;
> +    inherit boost;
> +    inherit Security;
> +    inherit CoreFoundation;
> +    inherit cctools;

```suggestion
    inherit sasl boost Security CoreFoundation cctools;
```
