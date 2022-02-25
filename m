From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs-migrator: 1.7.1 -> 2.0.2
Date: Fri, 25 Feb 2022 12:02:05 +0000
Message-ID: <161547.rc814712898@nixpkgs.nixlore.dev>
In-Reply-To: <161547.patch.2ff6ffe70b8b@nixpkgs.nixlore.dev>
References: <161547@nixpkgs.nixlore.dev> <161547.patch.2ff6ffe70b8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161547#discussion_r814712898
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ipfs-migrator/unwrapped.nix b/pkgs/applications/networking/ipfs-migrator/unwrapped.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Migrations for the filesystem repository of ipfs clients";
> +    homepage = "https://github.com/ipfs/fs-repo-migrations";
> +    license = licenses.mit;
> +    platforms = platforms.unix;

```suggestion
```
duplicates the default
