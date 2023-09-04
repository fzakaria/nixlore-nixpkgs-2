From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.resolvelib: 0.5.5 -> 1.0.1
Date: Mon, 04 Sep 2023 12:56:35 +0000
Message-ID: <253239.c1705228432@nixpkgs.nixlore.dev>
In-Reply-To: <253239@nixpkgs.nixlore.dev>
References: <253239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253239#issuecomment-1705228432
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ ansible-galaxy collection install -r requirements.yml --force
Starting galaxy collection install process
Process install dependency map

ERROR! ansible-galaxy requires resolvelib<0.9.0,>=0.5.3
```
for both `ansible_2_13` and `ansible_2_14`. Only `ansible_2_15` can remain if we want to bump resolvelib.
