From: "nathaniel-brough" <nathaniel-brough@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: Packaging the Flutter engine
Date: Tue, 29 Nov 2022 00:36:12 +0000
Message-ID: <201574.c1329923913@nixpkgs.nixlore.dev>
In-Reply-To: <201574@nixpkgs.nixlore.dev>
References: <201574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201574#issuecomment-1329923913
X-GitHub-Login: nathaniel-brough
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came here as I'm currently looking to package google/pigweed using nix (via a search for cipd). I think cipd can be built from source relatively easily and could potentially be packaged in nix itself. e.g.

`go get go.chromium.org/luci/cipd/client/cipd`

Will fetch and build cipd.
