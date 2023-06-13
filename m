From: "Animeshz" <Animeshz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundlerApp is unable to install/build gem from a git source
Date: Tue, 13 Jun 2023 06:56:27 +0000
Message-ID: <128223.c1588659712@nixpkgs.nixlore.dev>
In-Reply-To: <128223@nixpkgs.nixlore.dev>
References: <128223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128223#issuecomment-1588659712
X-GitHub-Login: Animeshz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like you're right @PuercoPop not installing manpages did somehow fix it, but not sure how you figured out...

What I find post trying that is that the problem resides exactly in these lines:

https://github.com/NixOS/nixpkgs/blob/278f364f1e7b67e26d84ca0c5d0dca56891c091f/pkgs/development/ruby-modules/bundler-app/default.nix#L68-L73
