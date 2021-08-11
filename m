From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add extraConfig
Date: Wed, 11 Aug 2021 16:05:59 +0000
Message-ID: <133318.c896954636@nixpkgs.nixlore.dev>
In-Reply-To: <133318@nixpkgs.nixlore.dev>
References: <133318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133318#issuecomment-896954636
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I also don't think this is the right way forward.

Having this option will provide yet another footgun / possible cause of breakage once we move to a modularized pam system.
