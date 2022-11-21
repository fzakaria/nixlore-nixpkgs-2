From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: use wrapper.nix for the native package too
Date: Mon, 21 Nov 2022 17:44:15 +0000
Message-ID: <200337.c1322431799@nixpkgs.nixlore.dev>
In-Reply-To: <200337@nixpkgs.nixlore.dev>
References: <200337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200337#issuecomment-1322431799
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's because meta isn't in drvAttrs because meta is "passthru" and not included in the drv

i'll fix it
