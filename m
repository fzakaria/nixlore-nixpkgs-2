From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools.streamLayeredImage: add fakeRootCommands option
Date: Thu, 18 Mar 2021 22:49:38 +0000
Message-ID: <116749.rc597293521@nixpkgs.nixlore.dev>
In-Reply-To: <116749.patch.057c7a2d58d2@nixpkgs.nixlore.dev>
References: <116749@nixpkgs.nixlore.dev> <116749.patch.057c7a2d58d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116749#discussion_r597293521
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -764,18 +768,24 @@ rec {
>          name = "${baseName}-customisation-layer";
>          paths = contentsList;
>          inherit extraCommands;
> +        inherit fakeRootCommands;

```suggestion
        inherit extraCommands fakeRootCommands;
```
