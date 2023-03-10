From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fabs: new package
Date: Fri, 10 Mar 2023 00:08:48 +0000
Message-ID: <220370.rc1131782802@nixpkgs.nixlore.dev>
In-Reply-To: <220370.patch.2e83fbc30a00@nixpkgs.nixlore.dev>
References: <220370@nixpkgs.nixlore.dev> <220370.patch.2e83fbc30a00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220370#discussion_r1131782802
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/fabs/default.nix b/pkgs/tools/backup/fabs/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    owner = "openafs-contrib";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-ejAcCwrOWGX0zsMw224f9GTWlozNYC0gU6LdTk0XqH0=";
> +  };
> +
> +  nativeBuildInputs = [
> +    perl # pod2man

```suggestion
    perl
```
