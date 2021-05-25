From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIS: random bumps
Date: Tue, 25 May 2021 16:43:46 +0000
Message-ID: <124299.c848040048@nixpkgs.nixlore.dev>
In-Reply-To: <124299@nixpkgs.nixlore.dev>
References: <124299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124299#issuecomment-848040048
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I know, but I try to stay to the LTR version in nixpkgs as much as possible, which currently is 3.16.7. I guess we could have a `qgis-latest` or something like that, but otherwise it sometimes is more difficult to backport things to stable release branches (at least it was when I started opting for the LTR releases).

I also have added the nixpkgs bump in your branch, but since it is not strictly required for the `proj-8` update, it could also go in a dedicated branch, depending on your preference.
