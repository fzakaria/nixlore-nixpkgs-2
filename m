From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rex: init at 1.13.4
Date: Tue, 24 May 2022 19:41:49 +0000
Message-ID: <173454.rc880887141@nixpkgs.nixlore.dev>
In-Reply-To: <173454.patch.4f0cf3d6787d@nixpkgs.nixlore.dev>
References: <173454@nixpkgs.nixlore.dev> <173454.patch.4f0cf3d6787d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173454#discussion_r880887141
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/rex/default.nix b/pkgs/tools/system/rex/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    FileShareDirInstall
> +    ParallelForkManager
> +    StringEscape
> +    TestDeep
> +    TestOutput
> +    TestUseAllModules
> +
> +    pkgs.rsync

can't you add `rsync` as an input instead of `pkgs`? that's the way we normally do this.
