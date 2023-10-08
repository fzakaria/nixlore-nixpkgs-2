From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-09-28
Date: Sun, 08 Oct 2023 16:20:40 +0000
Message-ID: <257792.c1752097433@nixpkgs.nixlore.dev>
In-Reply-To: <257792@nixpkgs.nixlore.dev>
References: <257792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257792#issuecomment-1752097433
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @NickCao, 5.2.0 → 5.3.0 had two different commits both in the main branch and staging-next and the bump from 5.3.0 to 5.4.0 did cause a merge conflict ( https://github.com/NixOS/nixpkgs/pull/257792#issuecomment-1751933671 ) but the revert (https://github.com/NixOS/nixpkgs/pull/259643) would be merged into staging-next so the update would be gone from both the main branch and staging-next as per the automatic merge workflow. UnU

Fortunately there was a conflict that caused manual review and kept the 5.4.0 version in staging-next during the merge.

Logline ( `git logline -- pkgs/development/python-modules/django-redis/`) on current staging-next.
```
*   7f16b623fc12 - Merge remote-tracking branch 'origin/master' into staging-next (10 hours ago) <Fabián Heredia Montiel>
|\  
| * a75818173cf7 - python311Packages.django-redis: 5.3.0 -> 5.4.0 (5 days ago) <Martin Weinelt>
* | 42dcc556e5f4 - python3Packages.django-redis: 5.2.0 -> 5.3.0 (11 days ago) <Martin Weinelt>
|/  
* 5708b08c88f5 - python3.django-redis: 5.2.0 -> 5.3.0 (13 days ago) <Yureka>
* 18bf35d603d2 - python311Packages.django-redis: Fix tests (6 months ago) <Martin Weinelt>
```
5708b08c88f5 and 42dcc556e5f4 were the dupes
