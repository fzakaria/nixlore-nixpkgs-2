From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] 3-minute delay at boot waiting for wpa_supplicant to restart; may also result in failure to configure the wireless interface
Date: Mon, 21 Dec 2020 22:53:03 +0000
Message-ID: <107341.c749241360@nixpkgs.nixlore.dev>
In-Reply-To: <107341@nixpkgs.nixlore.dev>
References: <107341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107341#issuecomment-749241360
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I have an idea but I don't know why it's hanging. Can you try setting this?
```
systemd.services.systemd-udev-settle.enable = false;
```
