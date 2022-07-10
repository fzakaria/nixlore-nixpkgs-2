From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xrootd: xrdcp "Could not load authentication handler", libXrdSec-5.so isn't found
Date: Sun, 10 Jul 2022 20:08:03 +0000
Message-ID: <169677.c1179790588@nixpkgs.nixlore.dev>
In-Reply-To: <169677@nixpkgs.nixlore.dev>
References: <169677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169677#issuecomment-1179790588
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably because `lib/libXrdUtils.so.3.0.0` has the wrong `RUNPATH`. How to fix that though? No idea.
