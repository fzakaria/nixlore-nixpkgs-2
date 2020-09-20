From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to get Harfbuzz-0.0.gir into gobject-introspection?
Date: Sun, 20 Sep 2020 19:25:27 +0000
Message-ID: <98341.c695825681@nixpkgs.nixlore.dev>
In-Reply-To: <98341@nixpkgs.nixlore.dev>
References: <98341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98341#issuecomment-695825681
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, it would be the haskell package's executable that needs to be wrapped (as that is what I believe the issue here is)

I believe the `*-gi` Haskell packages use GIRs to generate the bindings at build time (similarly to Rust).

> In my `/nix/store/10vkxyyap1spqphd73w198y3ig8120mb-harfbuzz-2.6.4-dev` there is no `gir` file. How did you get that?

We have only enabled building harfbuzz introspection files [recently](https://github.com/NixOS/nixpkgs/pull/93799) so you might need to update nixpkgs.
