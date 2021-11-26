From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unbound-full is broken on unstable
Date: Fri, 26 Nov 2021 11:02:06 +0000
Message-ID: <147358.c979883850@nixpkgs.nixlore.dev>
In-Reply-To: <147358@nixpkgs.nixlore.dev>
References: <147358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147358#issuecomment-979883850
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happened in the fixupPhase, maybe we should remove [these](https://github.com/NixOS/nixpkgs/blob/2cbda72c3fdcefc791581e6b2dc5092edad6100a/pkgs/tools/networking/unbound/default.nix#L108-L120) lines?
