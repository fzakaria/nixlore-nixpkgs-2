From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Thu, 26 Aug 2021 18:11:57 +0000
Message-ID: <135477.c906631595@nixpkgs.nixlore.dev>
In-Reply-To: <135477@nixpkgs.nixlore.dev>
References: <135477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135477#issuecomment-906631595
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

srtp 2.3.0 was switched from autoconf to cmake to fix cross-compilation, but the cmake doesn't produce a .pc file so it broke gstreamer-bad. We could update to srtp 2.4.0 and use the new meson support, which seems to fix cross-compilation while still generating a .pc file. Not sure what fallout there might be from doing so
