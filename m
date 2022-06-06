From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cgit: init
Date: Mon, 06 Jun 2022 20:31:38 +0000
Message-ID: <167319.c1147893608@nixpkgs.nixlore.dev>
In-Reply-To: <167319@nixpkgs.nixlore.dev>
References: <167319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167319#issuecomment-1147893608
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I moved it all to `services.cgit.*`. `services.cgit` is a list now, which seems uncommon in nixpkgs, but allows us to configure multiple instances of cgit.
