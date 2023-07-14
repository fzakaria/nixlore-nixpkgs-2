From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.mkDerivation: add better support for meson cross compiling
Date: Fri, 14 Jul 2023 11:13:54 +0000
Message-ID: <243436.c1635709633@nixpkgs.nixlore.dev>
In-Reply-To: <243436@nixpkgs.nixlore.dev>
References: <243436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243436#issuecomment-1635709633
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't want to expose "cross" things because this forces this cross/native bifurcation which makes things unmaintainable. Rather we should expose "host" things which can be used either way.

@dcbaker It's been a few years, but if one passes both machines files and the platform information aligns, what exactly will Meson do?
