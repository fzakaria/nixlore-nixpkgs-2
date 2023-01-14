From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.66.0 -> 1.66.1
Date: Sat, 14 Jan 2023 18:11:43 +0000
Message-ID: <210139.c1382875742@nixpkgs.nixlore.dev>
In-Reply-To: <210139@nixpkgs.nixlore.dev>
References: <210139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210139#issuecomment-1382875742
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

opened https://github.com/NixOS/nixpkgs/pull/210736 and https://github.com/NixOS/nixpkgs/pull/210738, both were caused by https://github.com/NixOS/nixpkgs/pull/207804 so we don't have to backport the changes, might be good to backport the dogdns fix though since it also makes the build reproducible

not sure about fractal though
