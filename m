From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texstudio: add qtwayland as dependency
Date: Tue, 14 Nov 2023 11:23:15 +0000
Message-ID: <249937.c1810022367@nixpkgs.nixlore.dev>
In-Reply-To: <249937@nixpkgs.nixlore.dev>
References: <249937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249937#issuecomment-1810022367
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> QT5 programs in Nix have qtwayland bundled due to historical reasons.

oh. but why not do the same for qt6? where/why was that decision made? so programs without wayland support don't have it unnecessarily?

sounds like someone should go through the qt6 apps in nixpkgs and check if they're actually running with wayland natively then.
