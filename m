From: "LAURAilway" <LAURAilway@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: 0.18.0 -> 0.19.0
Date: Tue, 29 Aug 2023 01:24:09 +0000
Message-ID: <250484.c1696635062@nixpkgs.nixlore.dev>
In-Reply-To: <250484@nixpkgs.nixlore.dev>
References: <250484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250484#issuecomment-1696635062
X-GitHub-Login: LAURAilway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit




> The reason I suspect the Electron mismatch is the problem, is that the unofficial AUR package had issues in the past, that were caused by using a different version of Electron to upstream.

Thanks for the suggestion, should be fixed by #252061  
(and in case anyone was curious, the default electron version was updated to 26 at pretty much the same time the FreeTube update was merged, so during testing, the electron version was still compatible)
