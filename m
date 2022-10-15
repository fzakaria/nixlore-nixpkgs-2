From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/steam: Add fonts to /usr/share/fonts in the FHS
Date: Sat, 15 Oct 2022 19:47:46 +0000
Message-ID: <195521.c1279820864@nixpkgs.nixlore.dev>
In-Reply-To: <195521@nixpkgs.nixlore.dev>
References: <195521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195521#issuecomment-1279820864
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fhsenv.nix doesn't have access to the nixos configuration does it? This passes through the nixos fonts.fonts option so that the user's selected fonts can be accessed by the steam FHS when under NixOS

Maybe just add a new optional argument for passing fonts to `fhsenv.nix` (like a list of paths to search for fonts), so the nixos module can inject them there?
