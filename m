From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable: network manager broken
Date: Wed, 10 Jun 2020 13:13:31 +0000
Message-ID: <90015.c641999526@nixpkgs.nixlore.dev>
In-Reply-To: <90015@nixpkgs.nixlore.dev>
References: <90015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90015#issuecomment-641999526
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, Removing `networking.networkmanager.enable = true;` from my config gets `nixos-rebuild switch --upgrade` working without any errors.
