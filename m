From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zincsearch: 0.3.5 -> 0.4.5, rename from zinc
Date: Sun, 04 Jun 2023 22:21:41 +0000
Message-ID: <218017.rc1217210539@nixpkgs.nixlore.dev>
In-Reply-To: <218017.patch.5570e24bd972@nixpkgs.nixlore.dev>
References: <218017@nixpkgs.nixlore.dev> <218017.patch.5570e24bd972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218017#discussion_r1217210539
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1716,6 +1716,7 @@ mapAliases ({
>    zdfmediathk = throw "'zdfmediathk' has been renamed to/replaced by 'mediathekview'"; # Converted to throw 2022-02-22
>    zimreader = throw "zimreader has been removed from nixpkgs as it has been replaced by kiwix-serve and stopped working with modern zimlib versions"; # Added 2021-03-28
>    zimwriterfs = throw "zimwriterfs is now part of zim-tools"; # Added 2022-06-10.
> +  zinc = throw "zinc was renamed to zincsearch"; # Added 2023-05-28

```suggestion
  zinc = zincsearch; # Added 2023-05-28
```
