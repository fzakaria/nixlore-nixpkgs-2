From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Seahub fails to start
Date: Tue, 21 Jun 2022 04:00:46 +0000
Message-ID: <173825.c1161232129@nixpkgs.nixlore.dev>
In-Reply-To: <173825@nixpkgs.nixlore.dev>
References: <173825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173825#issuecomment-1161232129
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can indeed reproduce the issue with:
```
nix-build -A seahub
CCNET_CONF_DIR=/var/lib/seafile/ccnet SEAFILE_CONF_DIR=/var/lib/seafile/data result/manage.py migrate
```
