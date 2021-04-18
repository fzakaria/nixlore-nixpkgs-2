From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nextcloud: Conditionally enable ImageMagick PHP extension
Date: Sun, 18 Apr 2021 10:07:02 +0000
Message-ID: <115372.c821967221@nixpkgs.nixlore.dev>
In-Reply-To: <115372@nixpkgs.nixlore.dev>
References: <115372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115372#issuecomment-821967221
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I don't think we should do incompatible config changes without a good reason (even in unstable).

Using `mkRemovedOptionModule` isn't a problem though.

> In any case, I think "ImageMagick is enabled" should remain the default.

Agreed. I'd suggest to set it to `true` by default. Would you agree with that, @dasJ?
