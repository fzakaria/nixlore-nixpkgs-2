From: "camelpunch" <camelpunch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microdude: init at 2.3
Date: Wed, 01 Mar 2023 15:10:17 +0000
Message-ID: <219003.c1450310860@nixpkgs.nixlore.dev>
In-Reply-To: <219003@nixpkgs.nixlore.dev>
References: <219003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219003#issuecomment-1450310860
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `--ignore-theme-index` to the `gtk-update-icon-cache` invocation in the program's Makefile to avoid running into:
```
gtk-update-icon-cache /nix/store/5cqga13h540lc0n9vykwqpg2namrp3v5-microdude-2.3/share/icons
gtk-update-icon-cache: No theme index file.
```
