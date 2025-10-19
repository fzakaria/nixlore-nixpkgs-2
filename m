From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/pam: add pwquality
Date: Sun, 19 Oct 2025 14:17:22 +0000
Message-ID: <158513.r3354515861@nixpkgs.nixlore.dev>
In-Reply-To: <158513@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513#pullrequestreview-3354515861
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reviewed the code. Main thing is the handling of `false`; not entirely sure which approach is best, but as long as they aren't handled like `true`, I think we're good.

Note that this bug only applies to the `pwquality.conf` file. The `pam.nix` module does seem to take care of `false` values.

Haven't done manual testing / UX.
