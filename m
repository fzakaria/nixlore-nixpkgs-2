From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/hostapd: Disable insecure TKIP, enable 802.11n/ac, usability
Date: Sat, 20 Jun 2020 21:39:50 +0000
Message-ID: <91188.c647048359@nixpkgs.nixlore.dev>
In-Reply-To: <91188@nixpkgs.nixlore.dev>
References: <91188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91188#issuecomment-647048359
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would really recommend adding a `settings` option here in addition to what you have to avoid hard coding options. https://github.com/NixOS/nixpkgs/pull/89662 is a recent example of what I'm talking about. See [RFC 42](https://github.com/NixOS/rfcs/pull/42) for more details.
