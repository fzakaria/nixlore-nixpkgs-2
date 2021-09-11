From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.wireless and services.hostapd should conflict?
Date: Sat, 11 Sep 2021 17:48:30 +0000
Message-ID: <137221.c917446102@nixpkgs.nixlore.dev>
In-Reply-To: <137221@nixpkgs.nixlore.dev>
References: <137221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137221#issuecomment-917446102
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it makes sense to add an assertion for this case. I should be able to add this, either to hostapd or the wpa_supplicant module.
