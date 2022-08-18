From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yuzu-{ea,mainline}: {2901,1131} -> {2907,1137}
Date: Thu, 18 Aug 2022 19:45:39 +0000
Message-ID: <186683.r1077905671@nixpkgs.nixlore.dev>
In-Reply-To: <186683@nixpkgs.nixlore.dev>
References: <186683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186683#pullrequestreview-1077905671
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally the patch is no longer needed, that’s nice :)

As for renaming the early access package, it looks like only the AUR calls it `yuzu-early-access` (though also no one besides nixpkgs calls it `yuzu-ea`), but it certainly also makes it clearer what it is.

Also, because you mentioned this in #187070: Maybe we could add `--set QT_QPA_PLATFORM xcb` to the `makeWrapper` arguments to simplify running it from Wayland (where often the platform is forced to `wayland` or `wayland-egl`)?
