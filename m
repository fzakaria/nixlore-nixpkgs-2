From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unicode-character-database: 13.0.0 -> 14.0.0
Date: Sun, 26 Dec 2021 07:26:05 +0000
Message-ID: <138892.c1001117218@nixpkgs.nixlore.dev>
In-Reply-To: <138892@nixpkgs.nixlore.dev>
References: <138892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138892#issuecomment-1001117218
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-138892-1]$ cat ./results/unicode-character-database/share/unicode/ReadMe.txt 
# Unicode Character Database
# Date: 2021-09-10, 17:22:00 GMT [KW]
# © 2021 Unicode®, Inc.
# Unicode and the Unicode Logo are registered trademarks of Unicode, Inc. in the U.S. and other countries.
# For terms of use, see https://www.unicode.org/terms_of_use.html
#
# For documentation, see the following:
# NamesList.html
# UAX #38, "Unicode Han Database (Unihan)"
# UAX #44, "Unicode Character Database"
# UTS #51, "Unicode Emoji"
#
# The UAXes and UTS #51 can be accessed at https://www.unicode.org/versions/Unicode14.0.0/

This directory contains the final data files
for the Unicode Character Database, for Version 14.0.0 of the Unicode Standard.
```

Change looks good to me (only when I pass `--package unicode-character-database`. failed to build this entire pr)
