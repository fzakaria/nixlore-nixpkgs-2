From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meme: 2017-09-10 -> 2020-05-28
Date: Thu, 03 Dec 2020 09:40:26 +0000
Message-ID: <104398.rc535015075@nixpkgs.nixlore.dev>
In-Reply-To: <104398.patch.11bb08e785e7@nixpkgs.nixlore.dev>
References: <104398@nixpkgs.nixlore.dev> <104398.patch.11bb08e785e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104398#discussion_r535015075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/meme/default.nix b/pkgs/applications/graphics/meme/default.nix
> @@ -1,19 +1,21 @@
> [...]
> +buildGoModule {
>    pname = "meme-unstable";
> -  version = "2017-09-10";
> -
> -  owner = "nomad-software";
> -  repo = "meme";
> -  goPackagePath = "github.com/${owner}/${repo}";
> +  version = "2020-05-28";

```suggestion
  version = "unstable-2020-05-28";
```
