From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemPackages: clean up
Date: Sun, 05 Jul 2020 11:10:16 +0000
Message-ID: <91213.c653874858@nixpkgs.nixlore.dev>
In-Reply-To: <91213@nixpkgs.nixlore.dev>
References: <91213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91213#issuecomment-653874858
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe its not wise to blow up the scope of this pr, but two other packages which can probably be removed without trouble are `awk` and the `time` command. `awk` will probably still be on the system for `stdenv` though, and `time` is a rather small binary (sans glibc).
