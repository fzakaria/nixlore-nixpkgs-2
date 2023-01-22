From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bcachefs patches no longer apply on linuxPackages_latest (6.1.6+)
Date: Sun, 22 Jan 2023 16:47:09 +0000
Message-ID: <212086.c1399540411@nixpkgs.nixlore.dev>
In-Reply-To: <212086@nixpkgs.nixlore.dev>
References: <212086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212086#issuecomment-1399540411
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I am now actually back at no longer applying kernel patches but just downloading the original kernel source.

>I proposed this in the past, but the other maintainer did not like it

i objected the change to patch approach previously (https://github.com/NixOS/nixpkgs/issues/121767#issuecomment-833002911)

>this would break it in unexpected ways

what now happened

>Until then, IIRC there's not much I can do without completely changing the derivation again.

that's a bad experience for the users

when just packaging upstream code, you can just revert the latest changes, so it always works for users

maybe move back to that approach? i don't think it has bigger downsides than this situation

cc @hyperfekt
