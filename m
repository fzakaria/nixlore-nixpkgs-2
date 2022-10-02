From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable checkMeta by default again
Date: Sun, 02 Oct 2022 12:44:47 +0000
Message-ID: <194058.c1264635256@nixpkgs.nixlore.dev>
In-Reply-To: <194058@nixpkgs.nixlore.dev>
References: <194058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194058#issuecomment-1264635256
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A type check that is only performed in some glitchy CI¹ – and doing a shallow type check at that anyways – is a farce

ofborg evaluates every package in the `release.nix` jobset with `checkMeta` set to `true`. I'm not sure what you mean by shallow, but there is no meaningful difference between what ofborg does and a normal user with `checkMeta = true` would do.

Not sure if “our CI doesn't work and we need to use downstream users as CI” is really the right argument against this change?
