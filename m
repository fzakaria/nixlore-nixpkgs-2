From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjpeg: modernize
Date: Mon, 26 Jul 2021 16:15:53 +0000
Message-ID: <131530.c886840885@nixpkgs.nixlore.dev>
In-Reply-To: <131530@nixpkgs.nixlore.dev>
References: <131530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131530#issuecomment-886840885
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-131530]$ nix log /nix/store/mm9wy5y292mhcfxa6hi2acyigkv8pj0f-libjpeg-9d.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/r1rxg5k8z0xjqq018b4ch0lcvxf4pbv0-jpegsrc.v9d.tar.gz
source root is jpeg-9d
setting SOURCE_DATE_EPOCH to timestamp 1578819984 of file jpeg-9d/README
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
cp: cannot stat '/share/libtool/config.guess': No such file or directory
```
