From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: refactor & update
Date: Tue, 25 Jan 2022 09:30:14 +0000
Message-ID: <156525.rc791518932@nixpkgs.nixlore.dev>
In-Reply-To: <156525.patch.4f0696a7e43f@nixpkgs.nixlore.dev>
References: <156525@nixpkgs.nixlore.dev> <156525.patch.4f0696a7e43f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156525#discussion_r791518932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -128,6 +128,7 @@ mapAliases ({
>    cide = throw "cide was deprecated on 2019-09-11: abandoned by upstream";
>    cinepaint = throw "cinepaint has been removed from nixpkgs, as it was unmaintained"; # added 2019-12-10
>    cifs_utils = cifs-utils; # added 2016-08
> +  citra = citra-nightly; # added 2022-01

```suggestion
  citra = citra-nightly; # added 2022-01-XX
```
date is missing
