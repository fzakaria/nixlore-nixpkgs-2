From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg path of pinentry listed by nixos is not installed ...
Date: Sun, 22 Nov 2020 18:48:12 +0000
Message-ID: <97861.c731812245@nixpkgs.nixlore.dev>
In-Reply-To: <97861@nixpkgs.nixlore.dev>
References: <97861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97861#issuecomment-731812245
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not very familiar with how the live cds currently look like, but both gnome3 and plasma5 environments should configure an appropriate pinentry flavour - so it might be just a matter of setting `programs.gnupg.agent.enable` in the graphical installer profile.

gnupg might already be in the closure anyways :shrug:
