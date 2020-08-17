From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update google-api-core
Date: Mon, 17 Aug 2020 16:41:51 +0000
Message-ID: <93231.c674987726@nixpkgs.nixlore.dev>
In-Reply-To: <93231@nixpkgs.nixlore.dev>
References: <93231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93231#issuecomment-674987726
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately, we already have more up-to-date versions in staging:
```
/nix/store/43i4y6jnqg2rkilic1wmbc9cm6sn95jy-python3.8-google-api-core-1.22.1
[09:40:41] jon@jon-desktop /home/jon/projects/nixpkgs (python-unstable)
$ nix-build -A python3Packages.google_auth
/nix/store/q2s0kw1h5d45n1myyfwnvkr3h5i6m2vs-python3.8-google-auth-1.20.1
[09:40:51] jon@jon-desktop /home/jon/projects/nixpkgs (python-unstable)
$
```
this will make their way to master in ~2 weeks
