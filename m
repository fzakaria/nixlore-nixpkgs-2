From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bambu-studio: init at 01.06.02.04
Date: Thu, 08 Jun 2023 05:18:24 +0000
Message-ID: <206495.c1581906036@nixpkgs.nixlore.dev>
In-Reply-To: <206495@nixpkgs.nixlore.dev>
References: <206495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206495#issuecomment-1581906036
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some good news, with the exception of the camera, this now builds and runs for me! 
```
NIXPKGS_ALLOW_INSECURE=1 nix-build -A bambu-studio && result/bin/bambu-studio
```

Not sure if it's updating to 23.05 or just the upstream repo changes you just pushed...  But it's good good :+1: :+1:
