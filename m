From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] konsave: init at 2.1.2
Date: Wed, 06 Sep 2023 20:29:37 +0000
Message-ID: <168475.r1614158524@nixpkgs.nixlore.dev>
In-Reply-To: <168475@nixpkgs.nixlore.dev>
References: <168475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168475#pullrequestreview-1614158524
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting this error now, for whatever reason. I think the change I suggested should resolve it.

```
       error: attribute 'fetchPypi' missing

       at /home/keenan/.cache/nixpkgs-review/pr-168475-1/nixpkgs/pkgs/applications/misc/konsave/default.nix:7:9:

            6|
            7|   src = python3.pkgs.fetchPypi {
             |         ^
            8|     inherit version;
```
