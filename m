From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmvg: unstable-2022-12-30 -> 2.1
Date: Tue, 13 Feb 2024 12:04:49 +0000
Message-ID: <256126.c1941368200@nixpkgs.nixlore.dev>
In-Reply-To: <256126@nixpkgs.nixlore.dev>
References: <256126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256126#issuecomment-1941368200
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linux build is failing because cmake can't find the flann cmake configuration so the lz4 flag isn't propagated. 

I'm going to make it not use external flann for now
