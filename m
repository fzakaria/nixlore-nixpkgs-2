From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mullvad VPN 2022-02 RPC Errors
Date: Thu, 28 Jul 2022 14:33:50 +0000
Message-ID: <183295.c1198224333@nixpkgs.nixlore.dev>
In-Reply-To: <183295@nixpkgs.nixlore.dev>
References: <183295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183295#issuecomment-1198224333
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please post your `/var/log/mullvad-vpn/daemon.log` here (censoring anything you don't want public)?

Additionally, you may want to peruse the files in your `/etc/mullvad-vpn` (specifically, the `settings.json`, as that's where the `relay_settings` are configured). Maybe even try moving that file out of the way, and re-logging in to your Mullvad account?
