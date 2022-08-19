From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sysbench: add macOS support
Date: Fri, 19 Aug 2022 12:39:30 +0000
Message-ID: <185750.rc950146952@nixpkgs.nixlore.dev>
In-Reply-To: <185750.patch.b4d75c9288de@nixpkgs.nixlore.dev>
References: <185750@nixpkgs.nixlore.dev> <185750.patch.b4d75c9288de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185750#discussion_r950146952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/sysbench/default.nix b/pkgs/development/tools/misc/sysbench/default.nix
> @@ -18,10 +27,31 @@ stdenv.mkDerivation rec {
> [...]
> +      server.
> +    '';
>      homepage = "https://github.com/akopytov/sysbench";
> +    downloadPage = "https://github.com/akopytov/sysbench/releases/tag/${version}";
> +    changelog = "https://github.com/akopytov/sysbench/blob/${version}/ChangeLog";
>      license = lib.licenses.gpl2;
> -    platforms = lib.platforms.linux;
> +    mainProgram = pname;

```suggestion
```
that is the default
