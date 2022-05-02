From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamermm: 1.10.0 -> unstable-2022-05-03
Date: Mon, 02 May 2022 18:23:23 +0000
Message-ID: <171274.c1115217569@nixpkgs.nixlore.dev>
In-Reply-To: <171274@nixpkgs.nixlore.dev>
References: <171274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171274#issuecomment-1115217569
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> switch to git fully using `fetchFromGitLab`

too much work, see https://github.com/NixOS/nixpkgs/issues/170186#issuecomment-1115029640

> Why not just fetchpatch the build fix

i wanted all 11 commits since 1.10.0
not just https://gitlab.gnome.org/GNOME/gstreamermm/-/merge_requests/4

... but yeah, adding 270 lines of patch to nixpkgs is not nice
maybe use both sources, tar and git
