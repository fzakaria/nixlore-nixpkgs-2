From: "clkamp" <clkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: init at 1.2.1
Date: Mon, 25 Sep 2023 20:40:38 +0000
Message-ID: <256884.c1734432043@nixpkgs.nixlore.dev>
In-Reply-To: <256884@nixpkgs.nixlore.dev>
References: <256884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256884#issuecomment-1734432043
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now the hash mismatch only occurred on darwin, also checked it again locally with
```shell
nix-prefetch-url --unpack https://github.com/just-buildsystem/justbuild/archive/refs/tags/v1.2.1.tar.gz | xargs nix hash to-sri --type sha256
``` 
Got the same result again. So please review again.
