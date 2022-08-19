From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Fri, 19 Aug 2022 18:22:21 +0000
Message-ID: <179962.rc950460344@nixpkgs.nixlore.dev>
In-Reply-To: <179962.r1079218047@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev> <179962.r1079218047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#discussion_r950460344
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/common.nix b/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/common.nix
> @@ -0,0 +1,47 @@
> [...]
> +    sed -e "s/iso-/ISO/" -e "s/.gml//" -i docbook.cat
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "DTD schemas for SGML variant of DocBook ${version}";
> +    maintainers = [ ];

```suggestion
    license = licenses.mit;
    maintainers = [ ];
```
