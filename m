From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tau-hydrogen: init at 1.0.11
Date: Mon, 11 Sep 2023 23:06:15 +0000
Message-ID: <251846.rc1322164539@nixpkgs.nixlore.dev>
In-Reply-To: <251846.patch.ef8ed516be80@nixpkgs.nixlore.dev>
References: <251846@nixpkgs.nixlore.dev> <251846.patch.ef8ed516be80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251846#discussion_r1322164539
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/tau-hydrogen/default.nix b/pkgs/data/icons/tau-hydrogen/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    librsvg
> +    xorg.xcursorgen
> +  ];
> +
> +  meta = with lib; {
> +    description = "The GTK icon theme for tauOS";
> +    homepage = "https://github.com/tau-OS/tau-hydrogen";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Only;
```

Using the more specific `gpl3Only` or `gpl3Plus` licenses are preferred (and in this case it's `gpl3Only`, since it doesn't specify "or any later version" anywhere the project discusses license)
