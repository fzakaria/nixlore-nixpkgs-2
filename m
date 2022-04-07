From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails on Raspberry Pi 3 B
Date: Thu, 07 Apr 2022 00:52:21 +0000
Message-ID: <167181.c1090968653@nixpkgs.nixlore.dev>
In-Reply-To: <167181@nixpkgs.nixlore.dev>
References: <167181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167181#issuecomment-1090968653
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you also switch to 21.11, upgrade and then rebuild consistently in the new configuration?

At the moment, it seems to me that the segfault triggers randomly (based on the configuration — when it triggers, it won't go away) since the same image both worked and didn't work for me earlier.
