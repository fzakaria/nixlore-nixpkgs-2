From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: module fod wants different hashes
Date: Tue, 13 Dec 2022 00:00:58 +0000
Message-ID: <205842.c1347547282@nixpkgs.nixlore.dev>
In-Reply-To: <205842@nixpkgs.nixlore.dev>
References: <205842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205842#issuecomment-1347547282
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was of the impression that feature derived consistent hashes across platforms

No, inconsistent hashes was the primary reason `proxyVendor` was added.

> while my x86_64-darwin system does use a case insensitive filesystem, I thought /nix/store did not

No, it is case insensitive as well.

> I know that go modules are all lowercase ...

See https://github.com/NixOS/nixpkgs/issues/129730
