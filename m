From: "camelpunch" <camelpunch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMix: copy package.json to support phoenix builds
Date: Sun, 16 Jul 2023 07:24:30 +0000
Message-ID: <240354.c1637004548@nixpkgs.nixlore.dev>
In-Reply-To: <240354@nixpkgs.nixlore.dev>
References: <240354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240354#issuecomment-1637004548
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried `mixRelease`? [According to the docs](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/beam.section.md#mix--erlangmk-build-tools-other), that's the function to use for applications, whereas `buildMix` is for libraries.

I've put together [phoenix-utils](https://github.com/code-supply/phoenix-utils), a flake that provides a function for building Phoenix apps - perhaps you could give that a whirl? So far I've got it working for a bare Phoenix app without Ecto. I haven't run into any need to mess with a `package.json`.
