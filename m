From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hunspellDicts.pt-pt + hunspellDicts.pt-br: init at 6.3.0.4
Date: Thu, 08 Dec 2022 18:50:19 +0000
Message-ID: <205144.rc1043708951@nixpkgs.nixlore.dev>
In-Reply-To: <205144.patch.9cde46f952ee@nixpkgs.nixlore.dev>
References: <205144@nixpkgs.nixlore.dev> <205144.patch.9cde46f952ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205144#discussion_r1043708951
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -284,7 +285,7 @@ let
>          homepage = "https://wiki.documentfoundation.org/Development/Dictionaries";
>          description = "Hunspell dictionary for ${shortDescription} from LibreOffice";
>          license = license;
> -        maintainers = with maintainers; [ vlaci ];
> +        maintainers = maintainers;

Maybe it's better to change this to

```
inherit license maintainers;
```
