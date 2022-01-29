From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: only use cryptsetup units if systemd was built with it
Date: Sat, 29 Jan 2022 13:17:36 +0000
Message-ID: <157053.c1024910197@nixpkgs.nixlore.dev>
In-Reply-To: <157053@nixpkgs.nixlore.dev>
References: <157053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157053#issuecomment-1024910197
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The condition is kind of ugly, but I'm not sure if there's a much better way to do it? Suggestions welcome.

you could add a boolean withCryptsetup to systemd.passthru. It might trigger a mass rebuild, however.
