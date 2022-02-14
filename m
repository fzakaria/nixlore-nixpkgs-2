From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade python sip
Date: Mon, 14 Feb 2022 22:27:59 +0000
Message-ID: <99936.c1039636145@nixpkgs.nixlore.dev>
In-Reply-To: <99936@nixpkgs.nixlore.dev>
References: <99936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99936#issuecomment-1039636145
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar it seems `sip` now points to sip 6.5.0, and there's a `sip_4` pointing to 4.19.25, so I guess this is solved?

However, it seems right now a lot of packages using `sip` are broken in weird ways - see https://github.com/NixOS/nixpkgs/issues/114051 and https://github.com/NixOS/nixpkgs/issues/120203, for example.
