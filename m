From: "kwshi" <kwshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Connman module does not work
Date: Tue, 24 Jan 2023 01:45:32 +0000
Message-ID: <199753.c1401295191@nixpkgs.nixlore.dev>
In-Reply-To: <199753@nixpkgs.nixlore.dev>
References: <199753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199753#issuecomment-1401295191
X-GitHub-Login: kwshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to see if you're experiencing the same issue as me-- could you try a few commands?
- Run `nixos-rebuild switch` instead of `nixos-rebuild boot`, and see if a systemd error message about `wpa_supplicant.service` pops up.
- `systemctl status '*wpa_supplicant*'`, see if there's an error message, and if so, what is it?
- Does running `sudo touch /etc/wpa_supplicant.conf` and then `nixos-rebuild switch` fix the issue for you?
