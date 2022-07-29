From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: add mysql/mariadb user authentication module
Date: Fri, 29 Jul 2022 16:41:43 +0000
Message-ID: <183717.rc933447610@nixpkgs.nixlore.dev>
In-Reply-To: <183717.patch.f23a1e6a54bb@nixpkgs.nixlore.dev>
References: <183717@nixpkgs.nixlore.dev> <183717.patch.f23a1e6a54bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183717#discussion_r933447610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/mysql.nix b/nixos/modules/config/mysql.nix
> @@ -0,0 +1,485 @@
> [...]
> +      };
> +      nss = mkOption {
> +        description = ''
> +          Settings for <literal>libnss-mysql</literal>.
> +
> +          All examples are from the <link
> +          xlink:href="https://github.com/saknopper/libnss-mysql/tree/master/sample/minimal">minimal example</link>
> +          of <literal>libnss-mysql</literal>, but they are modified with NixOS paths for bash.

```suggestion
          All examples are from the <link xlink:href="https://github.com/saknopper/libnss-mysql/tree/master/sample/minimal">minimal example</link>
          of <literal>libnss-mysql</literal>, but they are modified with NixOS paths for bash.
```
