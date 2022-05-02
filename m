From: "jwijenbergh" <jwijenbergh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify-tui: add collection variant patch
Date: Mon, 02 May 2022 18:15:24 +0000
Message-ID: <170915.c1115208911@nixpkgs.nixlore.dev>
In-Reply-To: <170915@nixpkgs.nixlore.dev>
References: <170915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170915#issuecomment-1115208911
X-GitHub-Login: jwijenbergh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah I thougt about that as well, but apparently they are just joined together if I read the [source ](https://github.com/NixOS/nixpkgs/blob/fa86dc70893ccc3836b6ac90c70bcde59647724b/pkgs/build-support/rust/build-rust-package/default.nix#L134) correctly. But hey if it works `¯\_(ツ)_/¯`
> 
If it works it works!

> 
> For me, it only occurred when I previously played my liked songs on my mobile phone or via the web client, and never through spotify-tui.
> 

Ah yes, can confirm that this fixes the issue. I could reproduce it by playing something on my phone in liked songs and then opening spotify-tui

> And I agree that an upstream update would be best, but as far as I understood rspotify had a lot of breaking changes, so it would take a considerable effort.

Yeah exactly, rspotify 0.11.0 apparently has a lot of breaking changes/api changes.

Anyways thanks for the patch!
