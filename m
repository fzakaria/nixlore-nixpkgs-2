From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox{,-bin}: 98.0.2 -> 99.0; firefox-esr: 91.7.1esr -> 91.8.0esr; rust-cbindgen: 0.20 -> 0.21
Date: Thu, 07 Apr 2022 16:23:54 +0000
Message-ID: <167255.c1091952830@nixpkgs.nixlore.dev>
In-Reply-To: <167255@nixpkgs.nixlore.dev>
References: <167255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167255#issuecomment-1091952830
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I'm getting the same issue with latest `nixos-unstable`. It's related to the content sandbox - running with `MOZ_DISABLE_CONTENT_SANDBOX=1` makes it work as expected for me. Could be related to https://bugs.gentoo.org/828070.
