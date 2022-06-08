From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stw: init at unstable-2022-02-04
Date: Wed, 08 Jun 2022 01:00:00 +0000
Message-ID: <176622.rc891824495@nixpkgs.nixlore.dev>
In-Reply-To: <176622.patch.2dcb8491343e@nixpkgs.nixlore.dev>
References: <176622@nixpkgs.nixlore.dev> <176622.patch.2dcb8491343e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176622#discussion_r891824495
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/stw/default.nix b/pkgs/applications/misc/stw/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  makeFlags = [ "CC:=$(CC)" "PREFIX=$(out)" ];
> +
> +  meta = with lib; {
> +    description = "A simple text widget for X resembling the watch(1) command";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ somasis ];
> +    platforms = platforms.unix;
> +  };

```suggestion
    broken = stdenv.isDarwin;
  };
```

Because ofborg said.
