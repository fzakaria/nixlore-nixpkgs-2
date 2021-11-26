From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teapot: init at 2.3.0
Date: Fri, 26 Nov 2021 13:40:03 +0000
Message-ID: <147440.rc757504156@nixpkgs.nixlore.dev>
In-Reply-To: <147440.patch.c86da07d5df5@nixpkgs.nixlore.dev>
References: <147440@nixpkgs.nixlore.dev> <147440.patch.c86da07d5df5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147440#discussion_r757504156
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/teapot/default.nix b/pkgs/applications/office/teapot/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +      since it breaks compatibility with the usual notions of big spreadsheet
> +      packages, it can also throw old syntactic cruft over board which many
> +      spreadsheets still inherit from the days of VisiCalc on ancient CP/M
> +      systems.
> +    '';
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ AndersonTorres ];
> +    platforms = platforms.unix;

This AFAIK is the default value, so it is not needed.
```suggestion
```
