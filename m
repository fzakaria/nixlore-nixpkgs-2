From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGraalvmNativeImage: allow overriding attributes
Date: Sat, 18 Feb 2023 11:24:57 +0000
Message-ID: <216855.c1435647264@nixpkgs.nixlore.dev>
In-Reply-To: <216855@nixpkgs.nixlore.dev>
References: <216855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216855#issuecomment-1435647264
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, what is more valuable, the level of complexity of the builder, or the ease of use of the packages it builds?

I would argue the latter is far more important, but that's just me. I think this could be avoided by doing `jar ? nil` and doing some logic in the `let`/`in` block instead of in the arguments. It might be less pretty, but I do think maintaining the expected functionality of `overrideAttrs` is quite important.
