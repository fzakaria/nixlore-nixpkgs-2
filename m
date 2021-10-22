From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: fix egl-wayland loading
Date: Fri, 22 Oct 2021 19:58:01 +0000
Message-ID: <139354.c949922916@nixpkgs.nixlore.dev>
In-Reply-To: <139354@nixpkgs.nixlore.dev>
References: <139354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139354#issuecomment-949922916
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfmoraes unless it's a regression I think I'd prefer to address that in another PR, for example @jonringer is already looking at revamping `/run/opengl`... it seems like the opencl stuff might be a candidate for being placed under `/run/somepath` as well.

see: https://github.com/NixOS/nixpkgs/issues/141803
