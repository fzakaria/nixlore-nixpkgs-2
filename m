From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcdr: init at 1.1.1
Date: Mon, 11 Sep 2023 22:46:07 +0000
Message-ID: <254630.rc1322146478@nixpkgs.nixlore.dev>
In-Reply-To: <254630.patch.7844807c9a68@nixpkgs.nixlore.dev>
References: <254630@nixpkgs.nixlore.dev> <254630.patch.7844807c9a68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254630#discussion_r1322146478
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fastcdr/default.nix b/pkgs/development/libraries/fastcdr/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +      A C++ library that provides two serialization mechanisms. One is the
> +      standard CDR serialization mechanism, while the other is a faster
> +      implementation that modifies the standard.
> +    '';
> +
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ panicgh ];
> +    platforms = with platforms; unix ++ windows;

```suggestion
    platforms = platforms.unix;
```

We don't have the machinery to play with Windows yet.
