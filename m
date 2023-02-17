From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] mastodon: 4.0.2 -> 4.1.0
Date: Fri, 17 Feb 2023 12:52:54 +0000
Message-ID: <216646.c1434605731@nixpkgs.nixlore.dev>
In-Reply-To: <216646@nixpkgs.nixlore.dev>
References: <216646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216646#issuecomment-1434605731
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with [@SuperSandro2000](https://github.com/NixOS/nixpkgs/pull/212316#issuecomment-1434462060) here and would rather not backport this minor release, but keep backports to patch releases (as in 4.1.x). Not out of any particular technical reasons, but because this feels like the general practice with backports on NixOS. Users should have a reasonable expectation of how much their Mastodon instance will change during a NixOS release cycle.

If you want to use the latest Mastodon release on 21.11, it is very easy to override the used package from nixos-unstable using overlays.
