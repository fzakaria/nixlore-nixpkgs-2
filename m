From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lc3tools: init at 0.12
Date: Mon, 23 Nov 2020 08:17:00 +0000
Message-ID: <104450.rc528527784@nixpkgs.nixlore.dev>
In-Reply-To: <104450.patch.2ed27dc1a11a@nixpkgs.nixlore.dev>
References: <104450@nixpkgs.nixlore.dev> <104450.patch.2ed27dc1a11a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104450#discussion_r528527784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/lc3tools/default.nix b/pkgs/development/tools/lc3tools/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  # it doesn't take `--prefix`
> +  prefixKey = "--installdir ";
> +
> +  meta = with stdenv.lib; {
> +    description = "Toolchain and emulator for the LC-3 architecture";
> +    license = licenses.gpl2;
> +    maintainers = [ maintainers.anna328p ];

```suggestion
    maintainers = with maintainers; [ anna328p ];
```

Small nitpick.
