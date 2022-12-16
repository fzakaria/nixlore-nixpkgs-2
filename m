From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs-14_x ships with broken node-gyp on darwin
Date: Fri, 16 Dec 2022 14:07:06 +0000
Message-ID: <206231.c1354889366@nixpkgs.nixlore.dev>
In-Reply-To: <206231@nixpkgs.nixlore.dev>
References: <206231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206231#issuecomment-1354889366
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The node-gyp version in Node 14 [hasn't changed since 2020](https://github.com/nodejs/node/commit/6cea3152fe5cb9d3238a47f422f43714a98e517b), so if this was working before, I find it weird that it suddenly broke. You *are* using the bundled node-gyp though, so...

cc @lilyinstarlight, did it ever work on Node 14? I find it hard to imagine that it *didn't* work, but who knows by this point given the patch's age.
