From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wipefreespace: init at 2.5
Date: Tue, 05 Jul 2022 00:42:48 +0000
Message-ID: <180132.rc913308621@nixpkgs.nixlore.dev>
In-Reply-To: <180132.patch.9573c61a7ce2@nixpkgs.nixlore.dev>
References: <180132@nixpkgs.nixlore.dev> <180132.patch.9573c61a7ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180132#discussion_r913308621
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/wipefreespace/default.nix b/pkgs/tools/filesystems/wipefreespace/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    xfsprogs
> +    reiserfsprogs
> +    reiser4progs
> +    jfsutils
> +    libuuid
> +  ];
> +
> +  nativeBuildInputs = [

`nativeBuildInputs` should be above `buildInputs`

Please enable `strictDeps`
