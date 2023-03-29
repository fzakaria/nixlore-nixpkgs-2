From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirrors: add cran mirrors
Date: Wed, 29 Mar 2023 02:15:06 +0000
Message-ID: <222993.c1487851056@nixpkgs.nixlore.dev>
In-Reply-To: <222993@nixpkgs.nixlore.dev>
References: <222993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222993#issuecomment-1487851056
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting that nix caches tarballs. I hadn't thought about getting them from there. Thanks for mentioning that. Posit uses packrat to containerize shiny apps (in Connect), and it gets redirected to an internal CRAN mirror. I wonder if could be made to read them from the nix store. I'll have to give it some thought separately.

Let me know if you'd like anything else tidied up in the current PR.
