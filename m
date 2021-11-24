From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant: wpa_dbus_property_changed errors
Date: Wed, 24 Nov 2021 07:34:40 +0000
Message-ID: <147219.c977606824@nixpkgs.nixlore.dev>
In-Reply-To: <147219@nixpkgs.nixlore.dev>
References: <147219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147219#issuecomment-977606824
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any problem at all or you're just reporting you noticed these lines in the log?

It seems they're just warnings that have been [fixed](https://w1.fi/cgit/hostap/commit/wpa_supplicant/dbus/dbus_new.c?id=23d87687c2428f3b94865580b0d33e05c03e6756) in a yet unrelease wpa_supplicant version. The reason they didn't do a bugfix release is probably because they're harmless.
