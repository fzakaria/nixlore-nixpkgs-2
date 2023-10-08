From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pzip: init at 0.2.0
Date: Sun, 08 Oct 2023 15:17:30 +0000
Message-ID: <257498.rc1349712704@nixpkgs.nixlore.dev>
In-Reply-To: <257498.rc1338323213@nixpkgs.nixlore.dev>
References: <257498@nixpkgs.nixlore.dev> <257498.rc1338323213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257498#discussion_r1349712704
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pz/pzip/package.nix b/pkgs/by-name/pz/pzip/package.nix
> @@ -0,0 +1,34 @@
> +{ lib
> +, buildGo121Module

> i was recently just happy that there was a document stating how something should be done

I really hope that part is only about migrating existing packages, but it's not. I don't see forcing generic attributes in new packages as a consequence of RFC 140, I'd like to ask @infinisil for clarification.

> as otherwise there are lots of different "styles" in the nixpkgs.

The use of `buildGo121Module` is indeed [already very divided](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20buildGo121Module&type=code) in nixpkgs.

> Thus, please feel free to either ignore my comment or adjust the code to guidelines.

I see your point, and I'm not approving this PR for an unresolved conservation.
