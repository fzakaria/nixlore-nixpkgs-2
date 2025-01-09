From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: option to determine SOURCE_DATE_EPOCH in fetchers
Date: Thu, 09 Jan 2025 13:07:31 +0000
Message-ID: <256270.c2580113445@nixpkgs.nixlore.dev>
In-Reply-To: <256270@nixpkgs.nixlore.dev>
References: <256270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256270#issuecomment-2580113445
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I really wouldn't want people to rely on this when better alternatives exist tbh.

This we can agree on, of course!

Currently, I think there are still cases where using the `SOURCE_DATE_EPOCH` attribute is not 'better': it adds a bit of noise and doesn't change when you `overrideAttrs` the `src` of a derivation. I do see the appeal when the package is updated via an automated updater anyway, but I suspect there's still quite a lot of packages that don't have those.
