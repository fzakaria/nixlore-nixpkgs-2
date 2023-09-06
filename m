From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {python3.pkgs.pybind11, cdrtools, nix}: disable fortify hardening on musl
Date: Wed, 06 Sep 2023 08:03:28 +0000
Message-ID: <253471.c1707863112@nixpkgs.nixlore.dev>
In-Reply-To: <253471@nixpkgs.nixlore.dev>
References: <253471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253471#issuecomment-1707863112
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, mkderivation doesn't seem to like null in this context

Right, this works for other attributes, but not hardeningDisable.
Changed it back to `lib.optional` and changed the base to staging.
