From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gh-eco: init 0.1.0
Date: Wed, 01 Jun 2022 15:55:50 +0000
Message-ID: <175699.c1143789913@nixpkgs.nixlore.dev>
In-Reply-To: <175699@nixpkgs.nixlore.dev>
References: <175699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175699#issuecomment-1143789913
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've incorporated all the suggestions. I'm pushing the changes (sry this is my first time and im a bit anxious sweat )

No pressure at all. We're almost there :)

---

a couple notes:

`maintainers: add helium18` should be `maintainers: add helium` if the attribute its named `helium`

https://github.com/NixOS/nixpkgs/pull/175699/files#diff-c1fcec3afa1da96245de1d7954ca721c979a5f25aee0e8b59d59d3d21e31f8faR5077

the deps file that's unused is still there and needs deleting

`pkgs/tools/misc/gh-eco/default.nix` can still benefit from running `nixpkgs-fmt`
