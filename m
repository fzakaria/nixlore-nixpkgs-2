From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: change authorizedKeysFiles
Date: Sat, 01 Aug 2020 18:12:17 +0000
Message-ID: <94434.c667568513@nixpkgs.nixlore.dev>
In-Reply-To: <94434@nixpkgs.nixlore.dev>
References: <94434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94434#issuecomment-667568513
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If use in `default/services/sshd.nix` `mkForce` configuration not working. Result only
```
AuthorizedKeysFile /etc/ssh/authorized_keys.d/%u
```
