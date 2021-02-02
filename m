From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Tue, 02 Feb 2021 21:39:25 +0000
Message-ID: <100655.c772009143@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-772009143
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw, this might be of some interest:
```
$ grep 'not found, ignoring' tmp/steam.log | sort -u
capture_one:libcidn.so.1 not found, ignoring
capture_one:libGLX_indirect.so.0 not found, ignoring
capture_one:libidn2.so.0 not found, ignoring
capture_one:libmvec.so.1 not found, ignoring
capture_one:libva-drm.so.1 not found, ignoring
capture_one:libva-glx.so.1 not found, ignoring
capture_one:libva.so.1 not found, ignoring
capture_one:libva-x11.so.1 not found, ignoring
capture_one:libvdpau.so.1 not found, ignoring
capture_one:libvulkan.so.1 not found, ignoring
capture_one:/nix/store/065bdxqdmkhcsi77mlwzjizy68xy9mb3-renderdoc-1.6/lib/librenderdoc.so not found, ignoring
```
should i add packages for these as well? they clearly weren't needed for the games i tested, but it might still be needed for something else? though some of these definitely don't need to be there.
