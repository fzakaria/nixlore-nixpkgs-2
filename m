From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.systemd: Fix compatibility with Python 3.10
Date: Sat, 25 Jun 2022 12:35:48 +0000
Message-ID: <178770.c1166274737@nixpkgs.nixlore.dev>
In-Reply-To: <178770@nixpkgs.nixlore.dev>
References: <178770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178770#issuecomment-1166274737
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When is this going to be merged ? I'm just having errors with fail2ban due to this I believe, when I just did `nixos-rebuild test --upgrade : 
```bash
fail2ban-server[64881]: ERROR: cannot import name 'MutableMapping' from 'collections' (/nix/store/6wiycdxh63mk4krdd75db0hshicna6yy-python3-3.10.4/li>
```
