From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: 1.7.0 -> 1.7.1, init rofi-wayland at 1.7.1-wayland1
Date: Mon, 29 Nov 2021 10:34:12 +0000
Message-ID: <147758.r817609430@nixpkgs.nixlore.dev>
In-Reply-To: <147758@nixpkgs.nixlore.dev>
References: <147758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147758#pullrequestreview-817609430
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've only read Nix code for now, I plan to make further review later.

NOTE: I'm very new in nixpkgs maintainership, so take the following with a grain of salt.
(👉 can someone more experienced give opinion?)

Since rofi & rofi-wayland are based on 2 different repos, shouldn't the wayland version live entirely in a separate Nix file?
Now if we try to update rofi but the repo for rofi-wayland is not up-to-date with rofi, it'll be hard to decouple.
Or is that something that the maintainer or others should very well be aware and manage?

What do you think?

---
Also minor note, in the commit msg for a package update it should mention the old/new version, and for a new package, mention its first version, maybe something likethis?
`rofi{,-wayland}: 1.7.0 -> 1.7.1, and init wayland support at 1.7.1-wayland1`
(still I'm not sure how it _should_ be done)
