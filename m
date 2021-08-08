From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nexus: add jvm package option
Date: Sun, 08 Aug 2021 13:53:48 +0000
Message-ID: <133092.rc684778927@nixpkgs.nixlore.dev>
In-Reply-To: <133092.patch.9cc181f5c624@nixpkgs.nixlore.dev>
References: <133092@nixpkgs.nixlore.dev> <133092.patch.9cc181f5c624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133092#discussion_r684778927
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nexus.nix b/nixos/modules/services/web-apps/nexus.nix
> @@ -19,6 +17,16 @@ in
> [...]
>  
> +      jdkPackage = mkOption {
> +        type = types.package;
> +        default = pkgs.openjdk8;
> +        defaultText = literalExample "pkgs.openjdk8";
> +        example = literalExample "pkgs.openjdk8";
> +        description = ''
> +          The jdk package to use

```suggestion
          The JDK package to use.
```
