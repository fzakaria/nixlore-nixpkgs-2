From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper, binutils-wrapper: add tests for hardening-flags-handling
Date: Thu, 30 Mar 2023 04:20:27 +0000
Message-ID: <217390.c1489668329@nixpkgs.nixlore.dev>
In-Reply-To: <217390@nixpkgs.nixlore.dev>
References: <217390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217390#issuecomment-1489668329
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why nixpkgs-review is ignoring the broken=true flag

I just ran into similar issue in https://github.com/NixOS/nixpkgs/pull/223671#issuecomment-1488554819 and wonder if `--extra-nixpkgs-config '{ allowBroken = false; }'` will help here.
