From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] 3-minute delay at boot waiting for wpa_supplicant to restart; may also result in failure to configure the wireless interface
Date: Wed, 16 Jun 2021 08:17:45 +0000
Message-ID: <107341.c862155447@nixpkgs.nixlore.dev>
In-Reply-To: <107341@nixpkgs.nixlore.dev>
References: <107341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107341#issuecomment-862155447
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, unless systemd-udev-settle is removed from *every* service, there is still the possibility of a deadlock like this.
There are a couple of services that still requires it: prominently gnome and zfs. There's nothing I can do besides waiting for upstream to fix the issue.i
