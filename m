From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus: add new configuration options
Date: Wed, 03 Nov 2021 13:40:59 +0000
Message-ID: <142654.c959105254@nixpkgs.nixlore.dev>
In-Reply-To: <142654@nixpkgs.nixlore.dev>
References: <142654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142654#issuecomment-959105254
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At some point we should probably rewrite the prometheus module to use [freeform options](https://nixos.org/manual/nixos/stable/index.html#sec-freeform-modules) rather than explicitly syncing every upstream option.

Personally, I quite like having a strictly typed set of options and wouldn't strip out the already defined stuff in favor of a generic freeform module. I had thought about somehow parsing the [upstream documentation](https://github.com/prometheus/prometheus/blob/main/docs/configuration/configuration.md) but it isn't all that machine-readable so that's probably not that good of an idea…
