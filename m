From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nb: init at 5.7.8
Date: Fri, 05 Feb 2021 14:06:06 +0000
Message-ID: <110962.rc570989949@nixpkgs.nixlore.dev>
In-Reply-To: <110962.rc570987902@nixpkgs.nixlore.dev>
References: <110962@nixpkgs.nixlore.dev> <110962.rc570987902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110962#discussion_r570989949
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nb/default.nix b/pkgs/applications/misc/nb/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin/
> +    mv nb $out/bin/
> +    mv bin/bookmark $out/bin/

Thanks, I'll incorporate this with other changes I'm making. I still need to decide whether or not to enable installing all the various optional dependencies from the package.
