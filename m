From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] audacity: 2.4.2 -> 3.0.2
Date: Tue, 04 May 2021 09:03:54 +0000
Message-ID: <121623.c831791549@nixpkgs.nixlore.dev>
In-Reply-To: <121623@nixpkgs.nixlore.dev>
References: <121623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121623#issuecomment-831791549
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `linuxHeaders` to `nativeBuildInputs` and `substituteInPlace` that path in src/FileNames.cpp to just "linux/magic.h". Or you could substitute it with `${linuxHeaders}/include/linux/magic.h` instead but it really shouldn't be this hardcoded in the first place.
