From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] xteve: init at 2.2.0.200
Date: Sat, 24 Dec 2022 14:43:11 +0000
Message-ID: <207509.rc1056832818@nixpkgs.nixlore.dev>
In-Reply-To: <207509.patch.4b36cf8eb35c@nixpkgs.nixlore.dev>
References: <207509@nixpkgs.nixlore.dev> <207509.patch.4b36cf8eb35c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207509#discussion_r1056832818
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xteve/default.nix b/pkgs/servers/xteve/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "2.2.0.200";
> +
> +in buildGoModule rec {
> +  pname = "xteve";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    inherit owner repo;

```suggestion
    owner = "xteve-project";
    repo  = "xTeVe";
```
