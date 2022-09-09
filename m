From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacsPackages.yes-no: init at 2017-10-01
Date: Fri, 09 Sep 2022 04:26:03 +0000
Message-ID: <190159.rc966615044@nixpkgs.nixlore.dev>
In-Reply-To: <190159.patch.99c2bdeb1a97@nixpkgs.nixlore.dev>
References: <190159@nixpkgs.nixlore.dev> <190159.patch.99c2bdeb1a97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190159#discussion_r966615044
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/yes-no/default.nix b/pkgs/applications/editors/emacs/elisp-packages/yes-no/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, fetchurl, trivialBuild }:
> +
> +trivialBuild {
> +  pname = "yes-no";
> +  version = "0";

```suggestion
  version = "2017-10-01";
```

Given that this is a spare file, the version number into it makes few to no sense. Indeed it was modified two times and the Version line wasn't updated.
