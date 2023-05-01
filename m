From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asusctl: 4.5.8 -> 4.6.2
Date: Mon, 01 May 2023 08:56:45 +0000
Message-ID: <228951.c1529494544@nixpkgs.nixlore.dev>
In-Reply-To: <228951@nixpkgs.nixlore.dev>
References: <228951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228951#issuecomment-1529494544
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some nitpicks:
- it's usually better to refer to the options by full path, e.g. `services.asusd` and not just `asusd`, so users can search the option name in the changelog
- the common term for "JSON based" in NixOS is "structured configuration"
- not supporting RON is more of a Nixpkgs issue than a Nix issue

I'd write something like

"`services.asusd` configuration now uses strings instead of structured configuration, as upstream switched to the [RON](https://github.com/ron-rs/ron) configuration format. Support for structured configuration may return when RON generation is implemented in nixpkgs."
