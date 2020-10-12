From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws-mail{,-gtk3}: 3.17.7->3.17.8 and refactoring
Date: Mon, 12 Oct 2020 17:26:49 +0000
Message-ID: <100143.r506793277@nixpkgs.nixlore.dev>
In-Reply-To: <100143@nixpkgs.nixlore.dev>
References: <100143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100143#pullrequestreview-506793277
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pros use [`lib.strings.enableFeature`](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.strings.enableFeature), but it's not that suprt important :). Unless, you would want to go all the way, and do something similar to what mpd does:

https://github.com/NixOS/nixpkgs/blob/62e614262ad4b9df3d40693350f516794e95ecda/pkgs/servers/mpd/default.nix#L35-L89

And use the word after `--disable-` as the attribute name.

All of this requires more Nix experience which is not mandatory, but is encouraged :). See another example:

https://github.com/doronbehar/nixpkgs/blob/c4ffa921a7ff5ef25f2ab867562fc29d76c622ef/pkgs/applications/radio/gnuradio/default.nix#L50
