From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hiraeth: init at 1.0.1
Date: Tue, 06 Jun 2023 15:15:01 +0000
Message-ID: <235790.rc1219837895@nixpkgs.nixlore.dev>
In-Reply-To: <235790.patch.afefa4fba28a@nixpkgs.nixlore.dev>
References: <235790@nixpkgs.nixlore.dev> <235790.patch.afefa4fba28a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235790#discussion_r1219837895
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/hiraeth/default.nix b/pkgs/servers/hiraeth/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +}:
> +buildGoModule rec {
> +  pname = "hiraeth";
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "lukaswrz";
> +    repo = pname;

```suggestion
    repo = "hiraeth";
```
