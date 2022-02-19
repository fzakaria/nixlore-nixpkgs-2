From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC] [RFT] nixos/pipewire: default to wireplumber
Date: Sat, 19 Feb 2022 21:45:17 +0000
Message-ID: <159546.c1046109273@nixpkgs.nixlore.dev>
In-Reply-To: <159546@nixpkgs.nixlore.dev>
References: <159546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159546#issuecomment-1046109273
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wireplumber isn't really designed to run system-wide, from what upstream told me. I'd rather add an assertion on this, unless someone wants to test it a lot.
