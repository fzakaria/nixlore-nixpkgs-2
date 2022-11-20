From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyodialog: 8.1601 -> 9.2-20220928
Date: Sun, 20 Nov 2022 05:01:32 +0000
Message-ID: <201248.rc1027225536@nixpkgs.nixlore.dev>
In-Reply-To: <201248.patch.909cfd2b8dd8@nixpkgs.nixlore.dev>
References: <201248@nixpkgs.nixlore.dev> <201248.patch.909cfd2b8dd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201248#discussion_r1027225536
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -301,6 +301,7 @@ mapAliases ({
>    cloud-print-connector = throw "Google Cloudprint is officially discontinued since Jan 2021, more info https://support.google.com/chrome/a/answer/9633006";
>    cquery = throw "cquery has been removed because it is abandoned by upstream. Consider switching to clangd or ccls instead"; # Added 2020-06-15
>    cups-googlecloudprint = throw "Google Cloudprint is officially discontinued since Jan 2021, more info https://support.google.com/chrome/a/answer/9633006";
> +  cups-kyodialog3 = lib.warn "cups-kyodialog3 has been renamed/replaced by cups-kyodialog" cups-kyodialog; # Added 2022-11-12

Why not an actual alias?
```suggestion
  cups-kyodialog3 = cups-kyodialog; # Added 2022-11-12
```
