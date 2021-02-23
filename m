From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pulseaudio: add hsphfpd support
Date: Tue, 23 Feb 2021 14:43:28 +0000
Message-ID: <103225.c784251174@nixpkgs.nixlore.dev>
In-Reply-To: <103225@nixpkgs.nixlore.dev>
References: <103225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103225#issuecomment-784251174
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`telephony_client` from this PR doesn't make sense. It results in telephone_client systemd service to always fail. This is because of this line:

https://github.com/pali/hsphfpd-prototype/blob/d294d064879591e9570ca3f444fa3eee2f269df8/telephony_client.pl#L8

It might be better to remove the service until there is an alternative that does actual UI things.
