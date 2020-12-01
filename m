From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replace wpa_supplicant with iwd in the (minimal) iso image
Date: Tue, 01 Dec 2020 14:08:07 +0000
Message-ID: <105560.c736574127@nixpkgs.nixlore.dev>
In-Reply-To: <105560@nixpkgs.nixlore.dev>
References: <105560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105560#issuecomment-736574127
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Generally iwd is in many (all?) ways superior

I disagree on that: I'm actually considering switching back to wpa_supplicant for two reasons:

* WPA2 enterprise auth is broken.
* I frequently have a weird issue where `iwd` disconnects itself for a brief moment from a wifi.
