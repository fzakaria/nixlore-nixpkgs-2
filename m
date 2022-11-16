From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Wed, 16 Nov 2022 19:05:17 +0000
Message-ID: <199599.c1317530097@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1317530097
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only issue is that this is backwards-incompatible since it was not needed before. But maybe we can make it so it always is readable.

Well, the wrappers are buit from a public source so not supposed to be secret, and «make them readable» happens at the same time as new wrapper gets used, so each generation will always have these things in a compatible way?
