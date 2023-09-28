From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uiua: init at unstable-2023-09-28
Date: Thu, 28 Sep 2023 17:44:00 +0000
Message-ID: <257673.c1739758739@nixpkgs.nixlore.dev>
In-Reply-To: <257673@nixpkgs.nixlore.dev>
References: <257673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257673#issuecomment-1739758739
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the package request issue, someone posted a working derivation ([link](https://git.sr.ht/~jshholland/nixos-configs/tree/master/item/home/uiua.nix)) and I see that they added an optional flag to enable audio support.

Here's the part from the install instructions about audio support: ([link](https://github.com/uiua-lang/uiua/blob/9b8c65332396f521f170b0ed3ce104b7a8bcf7c0/readme.md?plain=1#L33))

I did some testing, and it turns out you only need `alsa-lib` in `buildInputs`

Also, I don't really know what the right name for a flag like this should be. The linked derivation used `enableSound` but I think `enableAudio` or `audioSupport` would also be correct.
