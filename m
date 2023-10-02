From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php: add new Composer builder
Date: Mon, 02 Oct 2023 13:51:59 +0000
Message-ID: <248184.c1743058400@nixpkgs.nixlore.dev>
In-Reply-To: <248184@nixpkgs.nixlore.dev>
References: <248184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248184#issuecomment-1743058400
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit late on this, but does the buildComposerProject also have a guard against forgetting to update the FOD-hash? In yarn and Cargo builders, we include the lockfile in the fixed-output derivation, and then check that the lockfile in the deps FOD is the same as in src when building.
