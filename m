From: "impl" <impl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p4: 2021.2.2201121 -> 2022.1.2305383, build from source and remove unfree binaries
Date: Sun, 11 Sep 2022 04:02:21 +0000
Message-ID: <190105.c1242880981@nixpkgs.nixlore.dev>
In-Reply-To: <190105@nixpkgs.nixlore.dev>
References: <190105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190105#issuecomment-1242880981
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I suppose in theory you could implement a `fetchp4` fetcher and use it to acquire Jam, but it would introduce a dependency cycle like fetchurl<->curl (i.e., it would need a bootstrapping phase of some sort anyway) because p4 needs Jam to build itself, right?
