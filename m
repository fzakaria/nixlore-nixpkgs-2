From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nuvola Player
Date: Tue, 13 Apr 2021 14:18:02 +0000
Message-ID: <112379.c818773347@nixpkgs.nixlore.dev>
In-Reply-To: <112379@nixpkgs.nixlore.dev>
References: <112379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112379#issuecomment-818773347
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alternative: [mellowplayer](https://gitlab.com/ColinDuquesnoy/MellowPlayer), available as [nixpkgs.mellowplayer](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/mellowplayer/default.nix)
seems to be based on both QtWebEngine and chromium

mellowplayer's spotify plugin [requires](https://gitlab.com/ColinDuquesnoy/MellowPlayer/-/issues/384) chromium-widevine
but [nixpkgs.chromium](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/chromium/) does not provide chromium-widevine
and [nixpkgs.vivaldi-widevine](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/vivaldi/widevine.nix) is not detected
