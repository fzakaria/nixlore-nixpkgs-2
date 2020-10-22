From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pitivi crashes with gtk errors on startup
Date: Thu, 22 Oct 2020 16:39:25 +0000
Message-ID: <89691.c714617519@nixpkgs.nixlore.dev>
In-Reply-To: <89691@nixpkgs.nixlore.dev>
References: <89691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89691#issuecomment-714617519
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> Couldn’t recognize the image file format for file “/nix/store/...-pitivi-0.999/share/pitivi/pixmaps/asset-proxied.svg” (3)
> ```

I found that this issue is https://github.com/NixOS/nixpkgs/issues/56943#issuecomment-471137692; cc @jtojnar, and setting `strictDeps = false;` works around that for Pitivi.

PR in #101398.
