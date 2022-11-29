From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove -march=native
Date: Tue, 29 Nov 2022 22:30:18 +0000
Message-ID: <202687.c1331402908@nixpkgs.nixlore.dev>
In-Reply-To: <202687@nixpkgs.nixlore.dev>
References: <202687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202687#issuecomment-1331402908
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These impure flags should have been handled by the cc-wrapper

I wasn't aware of this behavior until it was mentioned [on Matrix](https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$kwZ2n5u0XL_rXBO8AknNSjv75jCmHoAhXw3GKshz794?via=nixos.org&via=matrix.org&via=nixos.dev) today. It affects usage in an impure `mkShell` environment as well, which can be surprising/undesirable. I opened #203675 so we can discuss about this.
