From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: 1.12.1 -> 1.12.2
Date: Sat, 10 Jul 2021 19:54:57 +0000
Message-ID: <129094.c877695329@nixpkgs.nixlore.dev>
In-Reply-To: <129094@nixpkgs.nixlore.dev>
References: <129094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129094#issuecomment-877695329
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Those commits are from June 1st where the release was made on July first. Are those only on master ? (just curious, feel free to ignore if you're busy).

The patches I added are reverts of commits that happened between 1.12.1 and 1.12.2.

> Should we not try to run the same version they are running?

Maybe. I'm not so sure if this issue is actually specific to pleroma, or if multi-derivation Nix builds of elixir software are broken in general with this "fix" release. Pleroma works fine with 1.12.1.
