From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkl: fix .pc file, add test
Date: Sun, 08 Nov 2020 16:31:54 +0000
Message-ID: <103005.c723623028@nixpkgs.nixlore.dev>
In-Reply-To: <103005@nixpkgs.nixlore.dev>
References: <103005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103005#issuecomment-723623028
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if the generic pkg-config checker could be enhances to run something like `pkg-config --cflags --libs *.pc` and verify all the paths on `-L/foo -I/bar` actually exist ...

That would be a really nice feature to have. `pkg-config` validation is really limited. I recently looked a bit at parsing `pc` files directly, but I didn't have much time to investigate how tricky variable substitution would be. But just calling `pkg-config` and parsing the library paths might be a good alternative.
