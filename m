From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant not able to associate with home wifi using default authProtocols list
Date: Wed, 22 Dec 2021 11:46:22 +0000
Message-ID: <151729.c999515421@nixpkgs.nixlore.dev>
In-Reply-To: <151729@nixpkgs.nixlore.dev>
References: <151729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151729#issuecomment-999515421
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From a user experience perspective i'd prefer to not have to know about all this and only set the authProtocols to something if i really need to tinker around if wpa_supplicant's default settings don't work... what do you think?

I agree. I didn't anticipate just changing the allowed protocols would have this sort of effects: it seems WPA3 support is still too rough to be enabled by default. I'll do some testing and possibly restrict them to something more conservative.
