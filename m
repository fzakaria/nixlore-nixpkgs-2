From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert google-fonts update to unstable, fixing Inconsolata
Date: Wed, 14 Jul 2021 20:20:32 +0000
Message-ID: <130209.r706684484@nixpkgs.nixlore.dev>
In-Reply-To: <130209@nixpkgs.nixlore.dev>
References: <130209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130209#pullrequestreview-706684484
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm against this for 2 reasons

1. It's not just reverting the `src` but also reverting improvements like setting it to `stdenvNoCC` (which `inconsolata/default.nix` should use too)
2. The `inconsolata/default.nix` can just change it's own `src` to refer to an older working commit of `google/fonts` rather than reverting every other font in the google-fonts repo to **2019**

Edit: also calling the previous dated version stable is not true, `google/fonts` doesn't have any stable releases, every dated release of `google/fonts` is unstable. It's just someone changed the version text to make that clear
