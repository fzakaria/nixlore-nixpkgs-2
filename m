From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/hostapd: Disable insecure TKIP, enable 802.11n/ac, usability
Date: Mon, 23 Nov 2020 09:26:09 +0000
Message-ID: <91188.c732036550@nixpkgs.nixlore.dev>
In-Reply-To: <91188@nixpkgs.nixlore.dev>
References: <91188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91188#issuecomment-732036550
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what an awful format… this can still be structured, e.g. by defining a `services.hostapd.bss` option, which then contains structured definitions of the networks it creates and is rendered into the "flat file" config.
