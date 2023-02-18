From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGraalvmNativeImage: allow overriding attributes
Date: Sat, 18 Feb 2023 11:32:07 +0000
Message-ID: <216855.c1435648384@nixpkgs.nixlore.dev>
In-Reply-To: <216855@nixpkgs.nixlore.dev>
References: <216855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216855#issuecomment-1435648384
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>But `overrideAttrs` is already broken for things like `src` and `version` (if someone sets only `version` and don't override `src`, the same issue you described occurs, and this is valid for any derivation that is not using `mkDerivation` new format that AFAIR were still in probation phase).

How is that an issue in any way, shape, or form? OBVIOUSLY you need to also override the SHA for the `src` and changing just `version` won't work. That is in no way an problem with `overrideAttrs`. It is a completely expected behavior.
