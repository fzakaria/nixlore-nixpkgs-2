From: "Kaukov" <Kaukov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Protonvpn-GUI fails to connect
Date: Fri, 24 May 2024 20:41:18 +0000
Message-ID: <128114.c2130323769@nixpkgs.nixlore.dev>
In-Reply-To: <128114@nixpkgs.nixlore.dev>
References: <128114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128114#issuecomment-2130323769
X-GitHub-Login: Kaukov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I used `nixos-23.11` as my base and only included `unstable` for `protonvpn-gui`, `networkmanager` (and its other packages), I couldn't connect to any server and I got unknown errors. My guess is I had missed another dependency I needed to pull from `unstable`.

When I set the URL to my `nixos` channel to `nixos-unstable`, I no longer face any issues with ProtonVPN and can successfully connect to the servers.

This issue is resolved for `nixos-unstable` 100%.
