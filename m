From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixopsUnstable` does not build on `x86_64-darwin` because of `zfs-user-2.1.5`
Date: Wed, 05 Oct 2022 15:43:20 +0000
Message-ID: <194333.c1268611222@nixpkgs.nixlore.dev>
In-Reply-To: <194333@nixpkgs.nixlore.dev>
References: <194333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194333#issuecomment-1268611222
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the fix for adding setuptools is pretty much done in poetry2nix (cc @K900), but there's a long tail of packages that will stop working because they depend on setuptools, and aren't yet packaged up in `nixpkgs`.
