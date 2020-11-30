From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cross-compile configuration for reMarkable 2 tablet
Date: Mon, 30 Nov 2020 20:16:13 +0000
Message-ID: <105432.c736017922@nixpkgs.nixlore.dev>
In-Reply-To: <105432@nixpkgs.nixlore.dev>
References: <105432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105432#issuecomment-736017922
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-compiled Nix appears to work:

```
reMarkable: ~/ /nix/store/xmk3w74wsq285sjjlzxwbwfyzbxa9vd4-nix-2.3.9-armv7l-unknown-linux-gnueabihf/bin/nix eval 'nixpkgs.hostPlatform.system'
"armv7l-linux"
```
