From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwm: restored config patch interface
Date: Fri, 28 May 2021 17:28:48 +0000
Message-ID: <124776.c850565094@nixpkgs.nixlore.dev>
In-Reply-To: <124776@nixpkgs.nixlore.dev>
References: <124776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124776#issuecomment-850565094
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you read the thread on the PR you'll see that it's not actually an option declared and documented in the dwm module, which is the reason for the removal.

https://search.nixos.org/options?channel=20.09&from=0&size=50&sort=relevance&query=dwm

https://github.com/NixOS/nixpkgs/blob/nixos-20.09/nixos/modules/services/x11/window-managers/dwm.nix

You'll also see the mention that we can bring it back if it's an issue for users.
I was expecting at least one NixOS dwm user to raise an issue asking for it back long before the 21.05 releasw.

Most people, and the docs that mention patching dwm, seem to modify it using an overlay with override attributes.

https://nixos.wiki/wiki/St#Using_DWM
https://www.reddit.com/r/NixOS/comments/egs3k6/how_to_configure_dwm_in_nixos/

If you want this option back it'd be best if you add the patches option explicitly to the module but since the release is soon please at least add a comment to avoid it being removed again in the future.
Also it'd be great if you could add yourself as the maintainer of the package & module to assist viric

---

If you want it included in the 21.05 release you'll want to mention it in this issue: #121972
