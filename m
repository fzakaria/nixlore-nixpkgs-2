From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mya: init at 1.0.0
Date: Fri, 28 Jul 2023 09:06:21 +0000
Message-ID: <240405.rc1277303803@nixpkgs.nixlore.dev>
In-Reply-To: <240405.rc1254929755@nixpkgs.nixlore.dev>
References: <240405@nixpkgs.nixlore.dev> <240405.rc1254929755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240405#discussion_r1277303803
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/myanimelist-cli/default.nix b/pkgs/applications/misc/myanimelist-cli/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    mkdir -p $out
> +    cp -a bin $out
> +    runHook postInstall
> +  '';
> +
> +  # You have to run this with MYANIMELIST_CLIENT_ID set.
> +  # Where to get one: https://myanimelist.net/apiconfig
> +  # Select the type "other".

@pbsds Do you plan to implement this feedback?
