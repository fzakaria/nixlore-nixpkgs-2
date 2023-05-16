From: "oschwald" <oschwald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python39Packages.geoip2
Date: Tue, 16 May 2023 23:45:37 +0000
Message-ID: <232181.c1550493348@nixpkgs.nixlore.dev>
In-Reply-To: <232181@nixpkgs.nixlore.dev>
References: <232181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232181#issuecomment-1550493348
X-GitHub-Login: oschwald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was an incompatibility between new versions of the `mocket` library and the `geoip2` tests. It was fixed in [this commit](https://github.com/maxmind/GeoIP2-python/commit/5545e8fef07a87f795f5649b21d4d7daea734c75). As pointed out above, 4.7.0 includes a fix.
