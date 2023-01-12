From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_18-bin: add darwin support
Date: Thu, 12 Jan 2023 01:08:50 +0000
Message-ID: <205584.rc1067608326@nixpkgs.nixlore.dev>
In-Reply-To: <205584.patch.a862d89303f2@nixpkgs.nixlore.dev>
References: <205584@nixpkgs.nixlore.dev> <205584.patch.a862d89303f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205584#discussion_r1067608326
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.8-bin.nix b/pkgs/development/compilers/julia/1.8-bin.nix
> @@ -1,5 +1,28 @@
> [...]
> +    # Tests require network access
> +    "Artifacts"
> +    "Downloads"
> +    "LazyArtifacts"
> +    "LibCURL"
> +    "LibGit2"
> +    "Sockets"
> +    "download"

IIUC these tests are currently being run on linux. why disable them universally now?
