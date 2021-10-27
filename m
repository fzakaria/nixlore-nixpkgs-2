From: "LiberalArtist" <LiberalArtist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Racket 8.0 CS: Can't build executables
Date: Wed, 27 Oct 2021 23:39:38 +0000
Message-ID: <114993.c953387228@nixpkgs.nixlore.dev>
In-Reply-To: <114993@nixpkgs.nixlore.dev>
References: <114993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114993#issuecomment-953387228
X-GitHub-Login: LiberalArtist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, some Guix users reported a similar issue in <https://github.com/racket/racket/issues/3969>. I'm not sure if @mflatt's fix in <https://github.com/racket/racket/commit/1629887071fe3cc8fe8af0a7aa0d3912509cb058> (which will be in the forthcoming Racket 8.3) will for you, but it would be good to hear from Nix users about potential further changes/improvements, e.g.:

> I'm inclined to leave the default in `variant.rkt` as-is for now. Probably a better choice is to raise an error when no answer is found or when `(cadr m)` isn't one of the expected values, but I'd rather keep things the same as much as possible at this point in the development cycle.

(I'll ping @marsam, since you merged https://github.com/NixOS/nixpkgs/pull/118490 recently.)
