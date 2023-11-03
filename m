From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clilol: init at 1.0.4
Date: Fri, 03 Nov 2023 14:41:15 +0000
Message-ID: <240994.rc1381796969@nixpkgs.nixlore.dev>
In-Reply-To: <240994.patch.c97ddafbb279@nixpkgs.nixlore.dev>
References: <240994@nixpkgs.nixlore.dev> <240994.patch.c97ddafbb279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240994#discussion_r1381796969
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/clilol/default.nix b/pkgs/applications/networking/clilol/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  vendorHash = "sha256-i4UG52Z1zTM4VHBaNf5IYfQKnpC5iZTkK6L5hyQ6f4s=";
> +
> +  # attempts to make calls to api.omg.lol
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "a CLI for omg.lol";

```suggestion
    description = "CLI for omg.lol";
```
