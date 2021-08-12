From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkvtoolnix is not building on Darwin
Date: Thu, 12 Aug 2021 07:11:50 +0000
Message-ID: <132675.c897403582@nixpkgs.nixlore.dev>
In-Reply-To: <132675@nixpkgs.nixlore.dev>
References: <132675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132675#issuecomment-897403582
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually that's been obsoleted since then. Using stdenv.mkDerivation is fine, but you will also need to add wrapQtAppsHook.

This issue proves why a custom `mkDerivation` for Qt application was a bad idea. I wonder why we don't just replace it everywhere with just `wrapQtAppsHook` now.
