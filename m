From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] proj: 8.2.1 -> 9.0.0
Date: Tue, 22 Mar 2022 13:12:12 +0000
Message-ID: <164879.c1075163122@nixpkgs.nixlore.dev>
In-Reply-To: <164879@nixpkgs.nixlore.dev>
References: <164879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164879#issuecomment-1075163122
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah -- if I turn off `doCheck` on darwin, the `bin` files do seem to work correctly based on a few manual tests, and running `otool` on the generated proj dylib seems like it's pointing everything to the right place.

This leads me to think the problem is actually only about the testing, not the building.
