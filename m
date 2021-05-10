From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Mon, 10 May 2021 04:22:26 +0000
Message-ID: <122374.rc629039774@nixpkgs.nixlore.dev>
In-Reply-To: <122374.patch.a48b3ff777c5@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.patch.a48b3ff777c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r629039774
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -30,6 +30,8 @@ Erlang.mk works exactly as expected. There is a bootstrap process that needs to
>  
>  For Elixir applications use `mixRelease` to make a release. See examples for more details.
>  
> +There is also a `buildMix` helper, whose behavior is closer to that of `buildErlangMk` and `buildRebar3`. The primary difference is that `mixRelease` fetches dependencies using `mix deps.get` and builds a release, `buildRebar3` accepts a list of dependencies in the `beamDeps` and compiles the package without buliding a release.

mixRelease accepts depencies as an argument.
Here I would put.
`The primary difference is that mixRelease makes a release, while buildMix would be used for just building a dependency`.
Open to variations of this if you have strong feelings.
Also I think you meant `buildMix` instead of buildRebar3
