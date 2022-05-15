From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Enable crash reporter by default.
Date: Sun, 15 May 2022 00:58:52 +0000
Message-ID: <171900.c1126835322@nixpkgs.nixlore.dev>
In-Reply-To: <171900@nixpkgs.nixlore.dev>
References: <171900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171900#issuecomment-1126835322
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `buildMozillaMach` packaging function creates a symbols output since #172710.

I've created https://github.com/mweinelt/mach-symbols-upload/ to faciliate automatic uploads from NixOS channels to https://symbols.mozilla.org. 

A few hours ago the first uploads for firefox, firefox-esr and thunderbird (both aarch64-linux and x86_64-linux) happened.

Would be delighted to see a new crash report to make sure everything works.
