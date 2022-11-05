From: "davidmehren" <davidmehren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc: 1.9.4 -> 1.9.5
Date: Sat, 05 Nov 2022 09:25:33 +0000
Message-ID: <198754.c1304457069@nixpkgs.nixlore.dev>
In-Reply-To: <198754@nixpkgs.nixlore.dev>
References: <198754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198754#issuecomment-1304457069
X-GitHub-Login: davidmehren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Node 18 is not supported, because the frontend cannot be built with it, because we use Webpack 4, which is [not compatible](https://github.com/webpack/webpack/issues/14532) with Node 17+.
Using the prebuilt frontend *should* work with 18, but we don't test that.
