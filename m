From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Sat, 09 Sep 2023 06:41:38 +0000
Message-ID: <119856.c1712433950@nixpkgs.nixlore.dev>
In-Reply-To: <119856@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#issuecomment-1712433950
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chenlijun99 I probably did, can't remember. I do have access to a few arm64 systems so I might have just compiled the image from there.

It looks like you're not actually cross-compiling. You probably want to set system to `x86_64-linux` and then set `nixpkgs.crossSystem`.
