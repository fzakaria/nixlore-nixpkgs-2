From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keybase package is incomplete
Date: Sat, 02 Jan 2021 16:49:46 +0000
Message-ID: <108091.c753497810@nixpkgs.nixlore.dev>
In-Reply-To: <108091@nixpkgs.nixlore.dev>
References: <108091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108091#issuecomment-753497810
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keybase (unluckily imho) needs the running service so you can put `services.keybase.enable = true;` in your system configuration or if you don't like having the service always active you can run `keybase service` to launch it in foreground without the need for a systemd unit
