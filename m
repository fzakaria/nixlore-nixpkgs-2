From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trackma: init at 0.8.4
Date: Fri, 01 Jul 2022 00:54:05 +0000
Message-ID: <179715.rc911538180@nixpkgs.nixlore.dev>
In-Reply-To: <179715.patch.a2403ed37f4e@nixpkgs.nixlore.dev>
References: <179715@nixpkgs.nixlore.dev> <179715.patch.a2403ed37f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179715#discussion_r911538180
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trackma/default.nix b/pkgs/tools/misc/trackma/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/z411/trackma";
> +    description = "Open multi-site list manager for Unix-like systems (ex-wMAL)";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```

`gpl3` is deprecated.
