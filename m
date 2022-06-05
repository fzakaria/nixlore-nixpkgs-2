From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcomix: init at 2.0.2; mcomix3: remove and alias it to mcomix
Date: Sun, 05 Jun 2022 17:48:58 +0000
Message-ID: <176424.rc889718037@nixpkgs.nixlore.dev>
In-Reply-To: <176424.patch.09e3c1209172@nixpkgs.nixlore.dev>
References: <176424@nixpkgs.nixlore.dev> <176424.patch.09e3c1209172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176424#discussion_r889718037
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -833,6 +833,7 @@ mapAliases ({
>    matrique = spectral; # Added 2020-01-27
>    maui-nota = libsForQt5.mauiPackages.nota; # added 2022-05-17
>    mcgrid = throw "mcgrid has been removed from nixpkgs, as it's not compatible with rivet 3"; # Added 2020-05-23
> +  mcomix3 = mcomix; # Added 2022-06-05

If I understand correctly, this is the case for a `throw`.

```suggestion
  mcomix3 = throw "mcomix3 is now deprecated in favor of original mcomix"; # Added 2022-06-05
```
