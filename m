From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2c: add some key reverse dependencies to passthru.tests
Date: Mon, 09 May 2022 14:11:15 +0000
Message-ID: <168921.rc868059853@nixpkgs.nixlore.dev>
In-Reply-To: <168921.patch.977f14fab122@nixpkgs.nixlore.dev>
References: <168921@nixpkgs.nixlore.dev> <168921.patch.977f14fab122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168921#discussion_r868059853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/re2c/default.nix b/pkgs/development/tools/parsing/re2c/default.nix
> @@ -33,6 +37,9 @@ stdenv.mkDerivation rec {
>      updateScript = nix-update-script {
>        attrPath = pname;
>      };
> +    tests = {
> +      inherit ninja spamassassin;

```suggestion
      inherit ninja php spamassassin;
```
