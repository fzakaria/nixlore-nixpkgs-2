From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restream: init at 1.1
Date: Sun, 25 Apr 2021 20:27:03 +0000
Message-ID: <120596.rc619872512@nixpkgs.nixlore.dev>
In-Reply-To: <120596.rc619865697@nixpkgs.nixlore.dev>
References: <120596@nixpkgs.nixlore.dev> <120596.rc619865697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120596#discussion_r619872512
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remarkable/reStream/default.nix b/pkgs/applications/misc/remarkable/reStream/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    # make the output directory
> +    mkdir -p $out/bin
> +
> +    # copy the reMarkable ARM binary to the output directory
> +    cp ${src}/restream.arm.static $out/bin

Cool. Is there a correct way to ship the binary? Or should I just leave that out?
