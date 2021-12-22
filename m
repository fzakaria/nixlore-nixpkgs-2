From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant not able to associate with home wifi using default authProtocols list
Date: Wed, 22 Dec 2021 11:30:56 +0000
Message-ID: <151729.c999504933@nixpkgs.nixlore.dev>
In-Reply-To: <151729@nixpkgs.nixlore.dev>
References: <151729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151729#issuecomment-999504933
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

i get the following output:

```
WPA2-PSK+SAE-CCMP
WPA2-PSK-CCMP
WPA2-PSK-CCMP
WPA2-PSK+SAE-CCMP
WPA2-PSK+SAE-CCMP
WPA2-PSK-CCMP
WPA2-PSK+SAE-CCMP
WPA2-PSK-CCMP
WPA2-PSK+SAE-CCMP
WPA2-PSK-CCMP
WPA2-PSK+SAE-CCMP
WPA2-PSK-CCMP
```

From a user experience perspective i'd prefer to not have to know about all this and only set the authProtocols to something if i really *need* to tinker around if wpa_supplicant's default settings don't work... what do you think?
