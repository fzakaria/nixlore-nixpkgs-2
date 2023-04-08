From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: init at 12.0.4
Date: Sat, 08 Apr 2023 22:03:17 +0000
Message-ID: <225322.c1500985830@nixpkgs.nixlore.dev>
In-Reply-To: <225322@nixpkgs.nixlore.dev>
References: <225322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225322#issuecomment-1500985830
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some differences between the directory structure of Tor Browser & Mullvad Browser:
[browser/config/mozconfigs/tor-browser](https://gitlab.torproject.org/tpo/applications/tor-browser/-/blob/tor-browser-102.9.0esr-12.5-1/browser/config/mozconfigs/tor-browser)
[browser/config/mozconfigs/mullvad-browser](https://gitlab.torproject.org/tpo/applications/mullvad-browser/-/blob/mullvad-browser-102.9.0esr-12.0-2/browser/config/mozconfigs/mullvad-browser)

I've been trying various things, but I keep getting that profile error.
