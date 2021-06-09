From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.snitun: 0.21.0 -> 0.27.0
Date: Wed, 09 Jun 2021 21:09:12 +0000
Message-ID: <126279.c858102987@nixpkgs.nixlore.dev>
In-Reply-To: <126279@nixpkgs.nixlore.dev>
References: <126279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126279#issuecomment-858102987
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > Perhaps we should disable it?

For macos I depend on Sandro and Martin. `hass-nabucasa` is the only module that I know and that is depending `snitun`. The issue would most likely be that if `hass-nabucasa` is disabled on Darwin then we no longer have Home Assistant for Darwin.
