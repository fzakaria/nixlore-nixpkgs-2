From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mods: add updateScript and tests.version
Date: Thu, 18 May 2023 00:53:18 +0000
Message-ID: <232530.rc1197224241@nixpkgs.nixlore.dev>
In-Reply-To: <232530.patch.72590183f0a1@nixpkgs.nixlore.dev>
References: <232530@nixpkgs.nixlore.dev> <232530.patch.72590183f0a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232530#discussion_r1197224241
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mods/default.nix b/pkgs/tools/misc/mods/default.nix
> @@ -18,6 +21,19 @@ buildGoModule rec {
> [...]
> +      rev-prefix = "v";
> +      ignoredVersions = ".(rc|beta).*";
> +    };
> +
> +    tests.version = testers.testVersion {
> +      package = mods;
> +      command = "mods --version";
> +      version = "${version}";

these are the defaults 
```suggestion
```
