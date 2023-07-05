From: "JeremiahSecrist" <JeremiahSecrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bambu-studio: init at 01.06.02.04
Date: Wed, 05 Jul 2023 16:52:44 +0000
Message-ID: <206495.c1622134456@nixpkgs.nixlore.dev>
In-Reply-To: <206495@nixpkgs.nixlore.dev>
References: <206495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206495#issuecomment-1622134456
X-GitHub-Login: JeremiahSecrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wonderful work so far, guys!
Can anyone else see if they run into the same issue? The application segfaults when doing the steps below.
Let me know if you want any more info.
**Steps:**
```bash
export NIXPKGS_ALLOW_INSECURE=1 REV=fb3cca0aa1f240de37da7a3567b38b2961416394
nix profile install --impure github:zhaofengli/nixpkgs/${REV}#bambu-studio
```
- Sign into bambu studio
- try to edit filament (image for context)
  ![image](https://github.com/NixOS/nixpkgs/assets/26032621/e3687e64-b5b4-4473-9eed-7713c7afc76a)
- witness segfault
