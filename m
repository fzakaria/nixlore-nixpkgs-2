From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.wireless and services.hostapd should conflict?
Date: Thu, 16 Sep 2021 06:36:57 +0000
Message-ID: <137221.c920619378@nixpkgs.nixlore.dev>
In-Reply-To: <137221@nixpkgs.nixlore.dev>
References: <137221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137221#issuecomment-920619378
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My idea was to check if `services.hostapd.interface` is in `wireless.interfaces`, so it would still allows you to run both hostapd and wpa_supplicant on different interfaces. If you want to switch between the two on a single interface, I'm not sure. Maybe just issue a warning?
