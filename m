From: "rinigus" <rinigus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Osmscout server
Date: Tue, 23 Feb 2021 12:14:08 +0000
Message-ID: <108354.c784158338@nixpkgs.nixlore.dev>
In-Reply-To: <108354@nixpkgs.nixlore.dev>
References: <108354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108354#issuecomment-784158338
X-GitHub-Login: rinigus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Thra11 : try to bump Valhalla to 3.1.0. I tested a bit with that version and OSM Scout Server looks to be working fine with it. From release notes, looks like Valhalla 3.1.0 supports geos 3.9. And I suspect that this undeclared uint64_t issue is fixed as well. If I remember correctly, I had to patch to get around that uint64_t issue. Hopefully, in newer Valhalla it is OK already.
