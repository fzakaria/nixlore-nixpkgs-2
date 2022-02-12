From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC] [RFT] nixos/pipewire: default to wireplumber
Date: Sat, 12 Feb 2022 14:16:18 +0000
Message-ID: <159546.c1037237621@nixpkgs.nixlore.dev>
In-Reply-To: <159546@nixpkgs.nixlore.dev>
References: <159546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159546#issuecomment-1037237621
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, i guess that is mainly a matter of documenting how to do it.

Actually the A2DP sink seems to be working even without config now. And I checked the upstream defaults and it seems they just enable all codecs by default now and rely on the hardware db to block problematic devices. So I expect very minimal breakage overall.
