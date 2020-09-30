From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Baloo on plasma5 indexes /nix and exclude list is not preserved
Date: Wed, 30 Sep 2020 12:31:03 +0000
Message-ID: <99120.c701359439@nixpkgs.nixlore.dev>
In-Reply-To: <99120@nixpkgs.nixlore.dev>
References: <99120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99120#issuecomment-701359439
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@x61s Can you please check the contents of `$HOME/.config/baloorc`? After rebooting, I see `/nix` is removed from the GUI, but it is still present in `$HOME/.config/baloorc`. The strange thing is that I have other paths excluded, too, and they _do_ remain in both places.

@worldofpeace The only thing I can offer to fix this right now is to disable Baloo.
