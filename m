From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] 3-minute delay at boot waiting for wpa_supplicant to restart; may also result in failure to configure the wireless interface
Date: Tue, 22 Dec 2020 09:13:34 +0000
Message-ID: <107341.c749436536@nixpkgs.nixlore.dev>
In-Reply-To: <107341@nixpkgs.nixlore.dev>
References: <107341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107341#issuecomment-749436536
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not related to wpa_supplicant in particular. It looks like having any service waiting for udev-settle will hang a `systemctl restart` indefinitely.
