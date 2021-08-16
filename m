From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-git: Add libudev
Date: Mon, 16 Aug 2021 00:27:10 +0000
Message-ID: <134275.c899136263@nixpkgs.nixlore.dev>
In-Reply-To: <134275@nixpkgs.nixlore.dev>
References: <134275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134275#issuecomment-899136263
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the issue on nixos-unstable and confirm that this change fixes it.

It is strange that the package broke, since it was not changed and i reviewed it. Maybe libudev was present in earlier nixos versions but not anymore?
