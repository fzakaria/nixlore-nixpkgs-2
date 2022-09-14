From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Wed, 14 Sep 2022 08:13:42 +0000
Message-ID: <189539.rc970474361@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc970112948@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc970112948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r970474361
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/default.nix b/pkgs/build-support/node/fetch-npm-deps/default.nix
> @@ -0,0 +1,138 @@
> [...]
> +          hash = "sha256-KRxwrEij3bpZ5hbQhX67KYpnY2cRS7u2EVZIWO1FBPM=";
> +        };
> +
> +        hostedGitDeps = makeTest {
> +          name = "hosted-git-deps";
> +
> +          src = fetchurl {
> +            url = "https://cyberchaos.dev/yuka/trainsearch/-/raw/e3cba6427e8ecfd843d0f697251ddaf5e53c2327/package-lock.json";

It might disappear at some point, but think in terms of years not months.
So yeah I think it should be fine.
