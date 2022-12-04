From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.licenses.cc-by-nd-30: Specify redistributable = true
Date: Sun, 04 Dec 2022 13:04:38 +0000
Message-ID: <203109.c1336407159@nixpkgs.nixlore.dev>
In-Reply-To: <203109@nixpkgs.nixlore.dev>
References: <203109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203109#issuecomment-1336407159
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The licenses you marked all have either "NC" or "ND", which both are kind of tricky for the end user. E.g. you may not have a NC license in your system closure when this system is used to provide a commercial service. It is therefore wise to have the user opt in. As we don't have a "non-commerical-only" flag (I think...), marking those as non-redistributable is a way of being on the safe side.
Regarding ND. If you are picky, even running "patchelf" on the binary might violate this.
