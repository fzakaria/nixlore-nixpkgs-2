From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Enable PIE by default
Date: Tue, 04 Jun 2024 19:18:21 +0000
Message-ID: <252310.c2148233457@nixpkgs.nixlore.dev>
In-Reply-To: <252310@nixpkgs.nixlore.dev>
References: <252310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252310#issuecomment-2148233457
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be generally in favour, but I think we should decide where we're making platform-specific decisions. If we disable the musl/static/aarch combination because it just plain doesn't work, we should probably knock it out using the `hardeningUnsupportedFlags` mechanism(s).
