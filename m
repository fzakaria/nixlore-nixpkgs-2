From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ucblogo: init at 6.2.2
Date: Mon, 07 Aug 2023 21:36:20 +0000
Message-ID: <204748.rc1286404056@nixpkgs.nixlore.dev>
In-Reply-To: <204748.patch.67814e545ae9@nixpkgs.nixlore.dev>
References: <204748@nixpkgs.nixlore.dev> <204748.patch.67814e545ae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204748#discussion_r1286404056
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ucblogo/default.nix b/pkgs/development/interpreters/ucblogo/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    gtk3
> +    wxGTK32
> +    wrapGAppsHook
> +  ];
> +  meta = with lib; {
> +    description = "Berkeley Logo interpreter";
> +    maintainers = with maintainers; [ hllizi ];
> +    license = lib.licenses.gpl3;

`gpl3` is deprecated, as it is unclear. Is it `gpl3Plus` or `gpl3Only`? [more info](https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/unclear-gpl.md)
