From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] influxdb2: 2.0.8 -> 2.1.1
Date: Thu, 16 Dec 2021 08:49:55 +0000
Message-ID: <147679.c995563233@nixpkgs.nixlore.dev>
In-Reply-To: <147679@nixpkgs.nixlore.dev>
References: <147679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147679#issuecomment-995563233
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We need to drop our UI stuff now that it's prebuilt (see [#150815 (files)](https://github.com/NixOS/nixpkgs/pull/150815/files)).

What do you mean? The ui is no longer built since commit b23d8aa39cd2f49ec908d395adcbe7a70274ad9b already.

> To discuss: I'd say that it's better to have separate packages for ui and for the server, and one package that does `buildEnv` for backwards compatibility (which we can drop later). This both makes it more parallel and gives us ability to bump them separately.

I also would be in favor of splitting out the cli into its own package. (this is what you meant, right?)
