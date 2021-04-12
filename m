From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pista: init at v0.1.5
Date: Mon, 12 Apr 2021 01:15:47 +0000
Message-ID: <118914.rc611276821@nixpkgs.nixlore.dev>
In-Reply-To: <118914.patch.b6461c156506@nixpkgs.nixlore.dev>
References: <118914@nixpkgs.nixlore.dev> <118914.patch.b6461c156506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118914#discussion_r611276821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pista/default.nix b/pkgs/tools/misc/pista/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "pista";
> +  version = "0.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "NerdyPepper";
> +    repo = "pista";
> +    rev = "v${version}";
> +    sha256 = "1nrqgl5r5ja95g5xhfvkvfz72g318pqc7yj4fwl6xnad19smvms0";

```suggestion
    sha256 = "0fbvi85vlh7pk0f6d2q05na2jpbgwpylwzzms6syvywk8dm9hd1f";
```
