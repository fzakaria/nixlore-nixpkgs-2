From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcscd's nixos module by default returns policykit auth errors
Date: Fri, 30 Apr 2021 05:35:45 +0000
Message-ID: <121121.c829851152@nixpkgs.nixlore.dev>
In-Reply-To: <121121@nixpkgs.nixlore.dev>
References: <121121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121121#issuecomment-829851152
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested and the workaround provided seems to work fine: `environment.systemPackages = [ pkgs.pcsclite ];`. My Discourse reply has more notes on my testing methodology. I've flipped between setups many times today and feel pretty sure that the workaround and your fix yesterday, combined, unblocks things.

I guess the fix could be as simple as including the workaround in the module
