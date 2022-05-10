From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] beets: major refactoring
Date: Tue, 10 May 2022 22:36:02 +0000
Message-ID: <172032.rc869729626@nixpkgs.nixlore.dev>
In-Reply-To: <172032.rc868916076@nixpkgs.nixlore.dev>
References: <172032@nixpkgs.nixlore.dev> <172032.rc868916076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172032#discussion_r869729626
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -1,279 +1,49 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "beetbox";
> +      repo = "beets";
> +      rev = "e06cf7969bfdfa4773049699320471be45d56054";
> +      hash = "sha256-yWwxYSzSSmx2UfCn0EBH23hQGZKSRn/c8ryvxLUeHdM=";
> +    };
> +    pluginOverrides = {
> +      limit = { };

Done.
