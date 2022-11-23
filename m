From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] netlify-cli: 6.13.2 -> 12.2.4, esbuild_netlify: 0.13.6 -> 0.14.39
Date: Wed, 23 Nov 2022 17:24:49 +0000
Message-ID: <201937.c1325422943@nixpkgs.nixlore.dev>
In-Reply-To: <201937@nixpkgs.nixlore.dev>
References: <201937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201937#issuecomment-1325422943
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on darwin, `--help` works on darwin, but I didn't get the dev server `passthru.tests` test to work yet. It wants to reverse proxy to a supposed web application server at port 3999, which doesn't exist. This may be a problem with the test itself, although it doesn't appear on linux.
