From: "DrPyser" <DrPyser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing libexec/virtualbox/VBoxSDL in virtualbox package
Date: Tue, 18 Oct 2022 17:30:59 +0000
Message-ID: <196594.c1282762855@nixpkgs.nixlore.dev>
In-Reply-To: <196594@nixpkgs.nixlore.dev>
References: <196594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196594#issuecomment-1282762855
X-GitHub-Login: DrPyser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this got resolved once I used `bud host drpyser-thinpad switch` instead of `nixos-rebuild switch --flake file:///path/to/my/flake`. I assume there was an issue in my setup, I'll have to investigate.
