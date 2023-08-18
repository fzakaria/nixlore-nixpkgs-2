From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub2: unreproducible localization resources
Date: Fri, 18 Aug 2023 06:25:08 +0000
Message-ID: <245356.c1683414050@nixpkgs.nixlore.dev>
In-Reply-To: <245356@nixpkgs.nixlore.dev>
References: <245356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245356#issuecomment-1683414050
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we haven't hit this problem before (with 2.06) because the `po` files are usually distributed along with the source tarball. Now (with 2.12-rc1) that we've switched to a git checkout the derivation is building the `po` files itself, and I suspect we're either not doing it right, or we're missing part of the process.
