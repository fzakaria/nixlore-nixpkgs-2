From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] didyoumean: init at 1.1.0
Date: Mon, 18 Apr 2022 23:42:54 +0000
Message-ID: <169146.rc852486729@nixpkgs.nixlore.dev>
In-Reply-To: <169146.patch.dcf8b95055b9@nixpkgs.nixlore.dev>
References: <169146@nixpkgs.nixlore.dev> <169146.patch.dcf8b95055b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169146#discussion_r852486729
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/didyoumean/default.nix b/pkgs/tools/misc/didyoumean/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  cargoSha256 = "sha256-4DbziI9enib4pm9/P4WEu15glIxtejaV2GCqbzuxxyw=";
> +
> +  buildInputs = with xorg; [ libxcb ];
> +
> +  meta = with lib; {
> +    description = "A CLI spelling corrector for when you're unsure";
> +    homepage = "https://github.com/hisbaan/didyoumean";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
