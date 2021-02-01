From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Desktop menu entries are missing from many desktop applications
Date: Mon, 01 Feb 2021 16:21:58 +0000
Message-ID: <111467.c770977779@nixpkgs.nixlore.dev>
In-Reply-To: <111467@nixpkgs.nixlore.dev>
References: <111467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111467#issuecomment-770977779
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream projects should provide `.desktop` files to populate the menus of the various Desktop environments. It would be possible for the maintainer of the affected packages to add an entry according to the [Desktop Menu Specification
](https://specifications.freedesktop.org/menu-spec/menu-spec-latest.html) manually but that's a kind of last resort because other distributions would not benefit.

I check that at least `virt-manager`, `gimp` and `polyphone` have `.desktop` files in their repos. I guess they were not added because there was no demand so far.
