From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 92 on Sway - Menus are invisible and freeze the whole UI
Date: Wed, 15 Sep 2021 16:27:47 +0000
Message-ID: <137649.c920172272@nixpkgs.nixlore.dev>
In-Reply-To: <137649@nixpkgs.nixlore.dev>
References: <137649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137649#issuecomment-920172272
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested this on amdgpu, nouveau, and i915 without problems.

I'm wondering whether @jmc-figueira  is actually using the patched version? Try to clone the `nixpkgs` repo, do `nix-build -A firefox` and see if it works correctly.

Alternatively, this should give you a firefox with the patch so you can make sure:
```
$ nix build /nix/store/by39zm9i4vhwd0i5pjnf4apf7lhqmpv9-firefox-unwrapped-92.0 --option binary-caches https://cache.nixos.org
```
