From: "martin-braun" <martin-braun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager's nm-online kills nixos-rebuild
Date: Sat, 15 Jul 2023 16:43:44 +0000
Message-ID: <180175.c1636822608@nixpkgs.nixlore.dev>
In-Reply-To: <180175@nixpkgs.nixlore.dev>
References: <180175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180175#issuecomment-1636822608
X-GitHub-Login: martin-braun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the issue on the MacBook Pro 2019 16,1 with t2 patches after switching to iwd, because of network issues.

```systemd.services.NetworkManager-wait-online.enable = lib.mkForce false;```

worked for me.
