From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Mon, 15 Dec 2025 13:27:51 +0000
Message-ID: <259641.c3655653586@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-3655653586
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also am i correct to asume, that I cant use a nixpkgs-* as a source for my nixos installation, and have to use a nixos-* one?

You _can_ but _shouldn't_. `nixpkgs-*` is packages only. So as long as release critical packages build (and some minimal testing), the channel moves forward. `nixos-*` is packages + heavy testing (installer, DE (yes, COSMIC is tested and included here), bootloaders, etc).
