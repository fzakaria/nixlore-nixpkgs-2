From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: module fod wants different hashes
Date: Tue, 13 Dec 2022 00:34:15 +0000
Message-ID: <205842.c1347576872@nixpkgs.nixlore.dev>
In-Reply-To: <205842@nixpkgs.nixlore.dev>
References: <205842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205842#issuecomment-1347576872
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> while we are using proxyVendor = true;, and this is not the default, I was of the impression that feature derived consistent hashes across platforms.

Does this mean your example doesn't have consistent hashes when using `proxyVendor`?

I'm getting consistent hashes on both darwin and linux with and without `proxyVendor`?
