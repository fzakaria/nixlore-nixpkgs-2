From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeplane: 1.9.14 -> 1.10.5; refactor
Date: Thu, 24 Nov 2022 15:17:33 +0000
Message-ID: <202372.c1326583038@nixpkgs.nixlore.dev>
In-Reply-To: <202372@nixpkgs.nixlore.dev>
References: <202372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202372#issuecomment-1326583038
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this is not pretty: the build target is now Java SE 15, so JDK 11 is too old; but the set of JDKs shipped jumps from 11 to 17, and 17 isn't supported without a newer version of Gradle, which the build scripts for freeplane 1.10.5 don't support.
