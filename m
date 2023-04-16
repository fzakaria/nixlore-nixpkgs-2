From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtiff: propagate libdeflate and format expression (resumed)
Date: Sun, 16 Apr 2023 07:01:11 +0000
Message-ID: <222518.c1510127115@nixpkgs.nixlore.dev>
In-Reply-To: <222518@nixpkgs.nixlore.dev>
References: <222518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222518#issuecomment-1510127115
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like some weird mess.  The direct dependency is only needed for static linking (`pkg-config --static`) but our libtiff does not install any static libs (by default).
