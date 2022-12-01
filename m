From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-lgc-plus: init at 20201206-phase3
Date: Thu, 01 Dec 2022 13:03:12 +0000
Message-ID: <201951.c1333733464@nixpkgs.nixlore.dev>
In-Reply-To: <201951@nixpkgs.nixlore.dev>
References: <201951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201951#issuecomment-1333733464
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so let me suggest a compromise:
- create the `noto-fonts-common` package (or any other name if there are objections)
- add a new option to the plasma module: `notoPackage`, which defaults to `pkgs.noto-fonts`, but the user can set it, i.e. `pkgs.noto-fonts-common`.

I don't really see a value in adding a -uncommon package. If you want all Noto fonts, you can just install the regular noto-fonts package, and I don't see a use case where users want to install all fonts except these in -common.

Could you agree to this?
