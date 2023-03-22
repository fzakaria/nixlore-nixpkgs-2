From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Wed, 22 Mar 2023 19:31:09 +0000
Message-ID: <217428.r1353340651@nixpkgs.nixlore.dev>
In-Reply-To: <217428@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#pullrequestreview-1353340651
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is a very promising direction.  Thank you for exploring it!  Since it's still early, I've focused my review only on the stdenv stuff, not any individual package modifications.

The biggest threat I see is the split binaries, so some more info on those would be great.
