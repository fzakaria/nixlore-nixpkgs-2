From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openresty: default more explicitly to no modules
Date: Wed, 09 Feb 2022 17:10:52 +0000
Message-ID: <158333.c1033995754@nixpkgs.nixlore.dev>
In-Reply-To: <158333@nixpkgs.nixlore.dev>
References: <158333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158333#issuecomment-1033995754
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-build -A nixosTests.openresty-lua` doesn't error out, but it doesn't look like it actually ran a VM either. Maybe the test is broken?

Perhaps you already built it in the past. You can try `nix-build openresty-lua.nix --check`. The test ran successfully on my side.
