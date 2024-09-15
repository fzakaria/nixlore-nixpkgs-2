From: "johanno" <johanno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UE5 (Unreal Engine 5 Game Engine)
Date: Sun, 15 Sep 2024 22:17:42 +0000
Message-ID: <124963.c2351811263@nixpkgs.nixlore.dev>
In-Reply-To: <124963@nixpkgs.nixlore.dev>
References: <124963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124963#issuecomment-2351811263
X-GitHub-Login: johanno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And in case you want to rebuild your stuff with vs code rename Engine/Build/BatchFiles/Linux/Build.sh and replace it with this:
```
#!/usr/bin/env bash
SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
steam-run $SCRIPT_DIR/Build.orig.sh $@
```

or probably just better run vs code in steam-run env.
