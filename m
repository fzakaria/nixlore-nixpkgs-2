From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem-config: make nokogiri use pkg-config
Date: Tue, 12 Jan 2021 03:49:55 +0000
Message-ID: <109076.c758377834@nixpkgs.nixlore.dev>
In-Reply-To: <109076@nixpkgs.nixlore.dev>
References: <109076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109076#issuecomment-758377834
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hadn't searched properly and found that the problem this is solving was already fixed in https://github.com/NixOS/nixpkgs/pull/108831 but maybe there's still value in using pkgconfig here instead of keeping the explicit build flags.
