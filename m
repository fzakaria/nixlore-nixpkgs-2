From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.wireless and services.hostapd should conflict?
Date: Wed, 15 Sep 2021 21:59:34 +0000
Message-ID: <137221.c920412022@nixpkgs.nixlore.dev>
In-Reply-To: <137221@nixpkgs.nixlore.dev>
References: <137221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137221#issuecomment-920412022
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've learned that there's some nuance here: it may be desirable to have wpa_supplicant installed but not enabled at startup to allow switching between AP and station mode without rebuilding, like [this](https://discourse.nixos.org/t/disable-a-systemd-service-while-having-it-in-nixoss-conf/12732/4?). So maybe the assertion would just be a hinderance?
