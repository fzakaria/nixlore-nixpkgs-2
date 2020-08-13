From: "codygman" <codygman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: microsoft teams shows black window with red border
Date: Thu, 13 Aug 2020 17:21:21 +0000
Message-ID: <95202.c673604283@nixpkgs.nixlore.dev>
In-Reply-To: <95202@nixpkgs.nixlore.dev>
References: <95202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95202#issuecomment-673604283
X-GitHub-Login: codygman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this by not launching exwm under kde, and instead launching exwm with xsession and adding the compton (or whatever it was renamed to) service for compositing. That means the kde compositor doesn't work with exwm I guess?

I'm not sure if this should be closed, a bug should be opened for exwm's package for not handling this, or if this is something that nix shouldn't handle.
