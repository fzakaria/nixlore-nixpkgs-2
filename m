From: "erincandescent" <erincandescent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-userdbd: add option to enable
Date: Sun, 10 Jul 2022 13:22:55 +0000
Message-ID: <180952.c1179728375@nixpkgs.nixlore.dev>
In-Reply-To: <180952@nixpkgs.nixlore.dev>
References: <180952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180952#issuecomment-1179728375
X-GitHub-Login: erincandescent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pam_systemd` is just a session module - it handles things like registering with logind

`pam_sduserdb` is an account module - it handles things like "is this account enabled?"
