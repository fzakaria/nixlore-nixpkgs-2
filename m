From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-cloud: init at 0.129.0
Date: Wed, 15 May 2024 13:18:36 +0000
Message-ID: <239378.rc1601633340@nixpkgs.nixlore.dev>
In-Reply-To: <239378.rc1508315116@nixpkgs.nixlore.dev>
References: <239378@nixpkgs.nixlore.dev> <239378.rc1508315116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239378#discussion_r1601633340
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yandex-cloud/package.nix b/pkgs/by-name/ya/yandex-cloud/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +      # so we can’t mark this a broken or bad platform if host platform does not
> +      # support SSE2. See also https://github.com/NixOS/nixpkgs/issues/132217
> +      #
> +      # Perhaps it would be possible to mark it as broken if platform declares
> +      # GO386=softfloat once https://github.com/NixOS/nixpkgs/pull/256761 is
> +      # ready and merged.
> +      (isLinux // isi686)
> +    ];

Done.
