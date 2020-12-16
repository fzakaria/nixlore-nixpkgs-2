From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.armv7l-hf-multiplatform.spidermonkey_78: error: field 'ufp' has incomplete type 'user_vfp'
Date: Wed, 16 Dec 2020 12:42:52 +0000
Message-ID: <106947.c746233170@nixpkgs.nixlore.dev>
In-Reply-To: <106947@nixpkgs.nixlore.dev>
References: <106947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106947#issuecomment-746233170
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks a lot like upstream bug [1526653 - Spidermonkey building error on Raspberry pi 3](https://bugzilla.mozilla.org/show_bug.cgi?id=1526653). I opened a PR for this (https://github.com/NixOS/nixpkgs/pull/86532) but haven't found the time to get back to it.
