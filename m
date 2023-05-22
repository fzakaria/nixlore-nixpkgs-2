From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-one-mono: init at 1.2.0
Date: Mon, 22 May 2023 23:23:10 +0000
Message-ID: <232467.rc1201291313@nixpkgs.nixlore.dev>
In-Reply-To: <232467.patch.89a924d1659e@nixpkgs.nixlore.dev>
References: <232467@nixpkgs.nixlore.dev> <232467.patch.89a924d1659e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232467#discussion_r1201291313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/intel-one-mono/default.nix b/pkgs/data/fonts/intel-one-mono/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  # use the `srcs` folder as the Root of the unpack phase
> +  sourceRoot = ".";
> +
> +  dontPatch = true;
> +  dontConfigure = true;
> +  dontBuild = true;
> +  doCheck = false;
> +  dontFixup = true;

```suggestion
```
which of those are no-ops?
