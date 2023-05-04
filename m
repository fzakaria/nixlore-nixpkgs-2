From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] offzip: init at 0.4.1
Date: Thu, 04 May 2023 13:58:23 +0000
Message-ID: <229819.rc1185062357@nixpkgs.nixlore.dev>
In-Reply-To: <229819.patch.12939b2d6ed7@nixpkgs.nixlore.dev>
References: <229819@nixpkgs.nixlore.dev> <229819.patch.12939b2d6ed7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229819#discussion_r1185062357
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/offzip/default.nix b/pkgs/tools/compression/offzip/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "a tool to unpack the zip data contained in any type of file";
> +    homepage = "https://aluigi.altervista.org/mytoolz.htm#offzip";
> +    license = lib.licenses.gpl2Plus;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ r-burns ];

```suggestion
    maintainers = with maintainers; [ r-burns ];
    platforms = platforms.unix;
```

You can call it alphabeTOC.
