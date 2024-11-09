From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoview: init at 2.3.13
Date: Sat, 09 Nov 2024 20:32:46 +0000
Message-ID: <240207.rc1835519042@nixpkgs.nixlore.dev>
In-Reply-To: <240207.patch.d7d4f598de9d@nixpkgs.nixlore.dev>
References: <240207@nixpkgs.nixlore.dev> <240207.patch.d7d4f598de9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240207#discussion_r1835519042
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photoview/frontend.nix b/pkgs/by-name/ph/photoview/frontend.nix
> @@ -0,0 +1,24 @@
> [...]
> +  makeCacheWritable = true;
> +  npmPackFlags = [
> +    "--ignore-scripts"
> +    "--cache"
> +    "cache"
> +  ];
> +
> +  NODE_ENV = "production npm prune";

```suggestion
  env.NODE_ENV = "production npm prune";
```
