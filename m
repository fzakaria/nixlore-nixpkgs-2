From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudio-module-xrdp package request
Date: Mon, 02 Jan 2023 20:13:13 +0000
Message-ID: <147730.c1369182280@nixpkgs.nixlore.dev>
In-Reply-To: <147730@nixpkgs.nixlore.dev>
References: <147730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147730#issuecomment-1369182280
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently stumbled upon a related problem. Currently (in nixos-22.11) xrdp session sets PULSE_SCRIPT environment variable pointing to a custom script which tries to `load-module module-xrdp-sink`. Unfortunately, currently it just fails silently so pulseaudio (if run a user) sees no cards at all. Very confusing.
