From: "Jedsek" <Jedsek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bilibili: init at 1.9.2-1
Date: Wed, 05 Apr 2023 12:51:31 +0000
Message-ID: <224794.rc1158477271@nixpkgs.nixlore.dev>
In-Reply-To: <224794.rc1158475884@nixpkgs.nixlore.dev>
References: <224794@nixpkgs.nixlore.dev> <224794.rc1158475884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224794#discussion_r1158477271
X-GitHub-Login: Jedsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/bilibili/default.nix b/pkgs/applications/video/bilibili/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +    ar x $src
> +    tar xf data.tar.xz
> +
> +    runHook postUnpack
> +  '';
> + 
> +  nativeBuildInputs = [ makeWrapper ];

there are no whitespace displayed in my editor, so strange
