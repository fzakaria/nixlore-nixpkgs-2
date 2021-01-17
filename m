From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] etebase-server: init at 0.7.0
Date: Sun, 17 Jan 2021 09:51:13 +0000
Message-ID: <104003.rc559121204@nixpkgs.nixlore.dev>
In-Reply-To: <104003.patch.d458869fc1e3@nixpkgs.nixlore.dev>
References: <104003@nixpkgs.nixlore.dev> <104003.patch.d458869fc1e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104003#discussion_r559121204
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etebase/default.nix b/pkgs/servers/etebase/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    pynacl
> +    pytz
> +    six
> +    sqlparse
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p "$out/bin" "$out/lib"

```suggestion
    mkdir -p $out/bin $out/lib
```
" are not required here because $out can't have spaces.
