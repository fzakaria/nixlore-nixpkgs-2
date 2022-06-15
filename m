From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] delve: remove restriction from platforms
Date: Wed, 15 Jun 2022 12:31:18 +0000
Message-ID: <177722.rc897920061@nixpkgs.nixlore.dev>
In-Reply-To: <177722.patch.32c7de170d41@nixpkgs.nixlore.dev>
References: <177722@nixpkgs.nixlore.dev> <177722.patch.32c7de170d41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177722#discussion_r897920061
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/delve/default.nix b/pkgs/development/tools/delve/default.nix
> @@ -34,6 +34,6 @@ buildGoModule rec {
>      homepage = "https://github.com/go-delve/delve";
>      maintainers = with maintainers; [ SuperSandro2000 vdemeester ];
>      license = licenses.mit;
> -    platforms = [ "x86_64-linux" ] ++ platforms.darwin;
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
```
that is the default of buildGoModule
