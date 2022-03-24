From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox - consider enabling Wayland by default
Date: Thu, 24 Mar 2022 02:08:35 +0000
Message-ID: <163206.c1076994765@nixpkgs.nixlore.dev>
In-Reply-To: <163206@nixpkgs.nixlore.dev>
References: <163206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163206#issuecomment-1076994765
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They cite that Ubuntu and Fedora are "carrying the patch", which is big boy words for very small real world changes.

- Ubuntu enables `MOZ_ENABLE_WAYLAND` 1y ago in a wrapper shellscript, just like `firefox-wayland` does
  https://bazaar.launchpad.net/~mozillateam/firefox/firefox.hirsute/revision/1478
- Fedora enables `MOZ_ENABLE_WAYLAND` 4y ago in a wrapper shellscript (`firefox-wayland.sh.in`) that gets used in `firefox-wayland.desktop`
  https://src.fedoraproject.org/rpms/firefox/c/c45606f4574eb364f78af13cde501c02c2207228?branch=rawhide

I'm not exactly sure how this is actionable, since `firefox-wayland` accomplishes the same.
