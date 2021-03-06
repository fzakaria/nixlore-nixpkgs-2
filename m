From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sat, 06 Mar 2021 20:06:29 +0000
Message-ID: <102547.c792043848@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-792043848
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK it kind of tries to, yes. But there is the matter of `context.objects` with its duplicate keys that while technically conformant, is strongly recommended against and straight up not supported in Nix (it merges or replaces duplicate keys instead) so I'll try to bring back some form of the `_SPA_DUP` hack to work around that. The fractional representation of `32/48000` is not valid JSON so not accepting that in quotes would be an upstream bug.
