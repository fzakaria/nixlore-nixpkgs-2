From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus: add new configuration options
Date: Wed, 03 Nov 2021 12:13:43 +0000
Message-ID: <142654.c958973339@nixpkgs.nixlore.dev>
In-Reply-To: <142654@nixpkgs.nixlore.dev>
References: <142654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142654#issuecomment-958973339
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... There are still a few config options missing, I'll add the remaining ones and then undraft it.

Sounds good. At some point we should probably rewrite the prometheus module to use [freeform options](https://nixos.org/manual/nixos/stable/index.html#sec-freeform-modules) rather than explicitly syncing every upstream option. But let's do that in some future PR...
