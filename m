From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bring gnat6 back
Date: Wed, 23 Aug 2023 23:57:08 +0000
Message-ID: <225191.c1690790558@nixpkgs.nixlore.dev>
In-Reply-To: <225191@nixpkgs.nixlore.dev>
References: <225191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225191#issuecomment-1690790558
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My assumptions:

- Latest coreboot 4.20 will build fine with the more recent gnat we already have in nixpkgs
- coreboot derivatives will eventually move on from coreboot 4.11 to more recent versions

If you want to build coreboot 4.11 from 2019, why don't you use a nixpkgs checkout from 2019, which has the gnat6 you need (more specifically `nix shell nixpkgs/nixos-21.05#gnat6` since gnat was already previously removed for being hard to maintain)?

Otherwise what is the expectation; until when do we keep this around?
