From: "QazCetelic" <QazCetelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Sun, 23 Jun 2024 18:17:57 +0000
Message-ID: <209192.rc1650157288@nixpkgs.nixlore.dev>
In-Reply-To: <209192.patch.f772d2e69b45@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.patch.f772d2e69b45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1650157288
X-GitHub-Login: QazCetelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/cockpit/default.nix b/pkgs/servers/monitoring/cockpit/default.nix
> @@ -0,0 +1,226 @@
> [...]
> +    "--with-default-session-path=/run/wrappers/bin:/run/current-system/sw/bin"
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  preBuild = ''
> +    patchShebangs \
> +      tools/test-driver

Perhaps `.../pkg/playground` could be deleted here?
