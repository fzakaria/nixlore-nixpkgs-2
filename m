From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lv_img_conv: init at 0.4.0
Date: Wed, 07 Dec 2022 12:36:02 +0000
Message-ID: <204924.c1340905079@nixpkgs.nixlore.dev>
In-Reply-To: <204924@nixpkgs.nixlore.dev>
References: <204924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204924#issuecomment-1340905079
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is `buildNpmPackage` the recommended way of adding packages nowadays

When possible, yeah. A more official/detailed notice will come out soon, but that's what we're moving towards due to the unwieldiness of nodePackages.

> This package requires `ts-node` and the native depencies of `node-canvas`, which are built using gyp. I'll see what can do.

Things should hopefully just work, though it may not be that simple. Let me know if you run into a snag, and I'd be happy to look at it.

(Side note, but I wonder why the package doesn't just compile the TypeScript instead of requiring ts-node... they even pull in the TypeScript compiler, so not really sure what they're doing there.)
