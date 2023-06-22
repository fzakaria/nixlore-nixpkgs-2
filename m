From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: fix credentialsFile injection
Date: Thu, 22 Jun 2023 07:35:30 +0000
Message-ID: <235388.c1602156185@nixpkgs.nixlore.dev>
In-Reply-To: <235388@nixpkgs.nixlore.dev>
References: <235388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235388#issuecomment-1602156185
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m using [sops](https://github.com/Mic92/sops-nix) (with host SSH key) for secrets management so I don’t have enough experience with `systemd-creds`. If someone is using systemd credentials, perhaps he can just set `LoadCredentialEncrypted` on the systemd service?
