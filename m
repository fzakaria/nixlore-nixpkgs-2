From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox, thunderbird, librewolf: Enable wayland support by default
Date: Thu, 17 Nov 2022 10:51:23 +0000
Message-ID: <201359.rc1025035384@nixpkgs.nixlore.dev>
In-Reply-To: <201359.patch.c156bdf40d2f@nixpkgs.nixlore.dev>
References: <201359@nixpkgs.nixlore.dev> <201359.patch.c156bdf40d2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201359#discussion_r1025035384
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1462,6 +1465,7 @@ mapAliases ({
>    tftp_hpa = throw "'tftp_hpa' has been renamed to/replaced by 'tftp-hpa'"; # Converted to throw 2022-02-22
>    thunderbird-68 = throw "Thunderbird 68 reached end of life with its final release 68.12.0 on 2020-08-25";
>    thunderbird-bin-68 = thunderbird-68;
> +  thunderbird-wayland = thunderbird;

```suggestion
  thunderbird-wayland = thunderbird; # Added 2022-11-15
```

pushing an update in a second.
