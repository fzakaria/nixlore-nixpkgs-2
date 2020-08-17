From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.prawcore: 1.4.0 -> 1.5.0
Date: Mon, 17 Aug 2020 11:55:35 +0000
Message-ID: <95673.c674837203@nixpkgs.nixlore.dev>
In-Reply-To: <95673@nixpkgs.nixlore.dev>
References: <95673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95673#issuecomment-674837203
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sopel breakage is unrelated to this bump.

python38Packages.sopel
```
ERROR: Could not find a version that satisfies the requirement geoip2<5.0,>=4.0; python_version >= "3.6" (from sopel==7.0.5) (from versions: none)
ERROR: No matching distribution found for geoip2<5.0,>=4.0; python_version >= "3.6" (from sopel==7.0.5)
```
python37Packages.sopel
```
ERROR: Could not find a version that satisfies the requirement praw<6.0.0,>=4.0.0 (from sopel==7.0.5) (from versions: none)
ERROR: No matching distribution found for praw<6.0.0,>=4.0.0 (from sopel==7.0.5)
```
