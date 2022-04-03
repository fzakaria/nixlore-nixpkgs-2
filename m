From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystalline: init at 0.7.0
Date: Sun, 03 Apr 2022 15:02:49 +0000
Message-ID: <163021.rc841235488@nixpkgs.nixlore.dev>
In-Reply-To: <163021@nixpkgs.nixlore.dev>
References: <163021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163021#discussion_r841235488
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/crystal/default.nix b/pkgs/development/tools/crystal/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  # with crystalline's shard.lock file in the current directory
> +  shardsFile = ./shards.nix;
> +
> +  crystalBinaries.pname.src = "src/${pname}.cr";
> +
> +  meta = with lib; {
> +    description = "A Language Server for Crystal";
> +    homepage = "https://github.com/${src.owner}/${pname}";

```suggestion
    homepage = "https://github.com/elbywan/${pname}";
```
