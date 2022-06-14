From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.types: Add deferredModule
Date: Tue, 14 Jun 2022 17:35:26 +0000
Message-ID: <163617.r1006270917@nixpkgs.nixlore.dev>
In-Reply-To: <163617@nixpkgs.nixlore.dev>
References: <163617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163617#pullrequestreview-1006270917
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other than two nits this looks good. I tested this with https://github.com/infinisil/dream2nix-modules, a demo for using the module system for dream2nix created with feedback from @DavHau at Zurihac. Turns out `deferredModule` is just what was needed there
