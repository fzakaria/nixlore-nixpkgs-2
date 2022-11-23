From: "panda2134" <panda2134@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] netlify-cli: 6.13.2 -> 12.2.4, esbuild_netlify: 0.13.6 -> 0.14.39
Date: Wed, 23 Nov 2022 18:02:38 +0000
Message-ID: <201937.c1325462417@nixpkgs.nixlore.dev>
In-Reply-To: <201937@nixpkgs.nixlore.dev>
References: <201937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201937#issuecomment-1325462417
X-GitHub-Login: panda2134
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It wants to reverse proxy to a supposed web application server at port 3999, which doesn't exist. This may be a problem with the test itself, although it doesn't appear on linux.

It might be related to the firewall on MacOS, which pops up a warning and closes it in half a second. This is what happened on my Mac.
