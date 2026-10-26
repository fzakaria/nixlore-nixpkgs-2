From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rill: init at 0.7.0
Date: Mon, 26 Oct 2026 21:52:48 +0000
Message-ID: <575637.rc4382938969@nixpkgs.nixlore.dev>
In-Reply-To: <575637.patch.45cc28010610@nixpkgs.nixlore.dev>
References: <575637@nixpkgs.nixlore.dev> <575637.patch.45cc28010610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575637#discussion_r4382938969
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261026215248.D9Z1wWTYjOUNrfyrN0aVuBlLdPLKTnsL3cqsJ8Uvp9U@z>

> diff --git a/pkgs/by-name/ri/rill/package.nix b/pkgs/by-name/ri/rill/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    wayland
> +    wayland-protocols
> +    libxkbcommon
> +  ];
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };

```suggestion
  passthru.updateScript = nix-update-script { };
```

nit: flatten, since there won't likely be any thing added so we don't need to worry about not having clean diff.
