From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Misc cleanups and minor formatting
Date: Mon, 08 Nov 2021 21:00:03 +0000
Message-ID: <145101.rc745088730@nixpkgs.nixlore.dev>
In-Reply-To: <145101.patch.4ee38da0c686@nixpkgs.nixlore.dev>
References: <145101@nixpkgs.nixlore.dev> <145101.patch.4ee38da0c686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145101#discussion_r745088730
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/metar/default.nix b/pkgs/applications/misc/metar/default.nix
> @@ -27,5 +26,7 @@ stdenv.mkDerivation {
>        more work in the area of clouds need to be done, as support for Cumulus or
>        Cumulunimbus is not yet decoded.
>      '';
> +    license = licenses.gpl2;
> +    maintainers = [ maintainers.zalakain ];

```suggestion
    license = licenses.gpl2Plus;
    maintainers = with maintainers; [ zalakain ];
```
