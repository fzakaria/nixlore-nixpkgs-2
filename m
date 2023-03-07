From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkd-dispatcher: add rules option
Date: Tue, 07 Mar 2023 20:34:27 +0000
Message-ID: <218633.r1329479895@nixpkgs.nixlore.dev>
In-Reply-To: <218633@nixpkgs.nixlore.dev>
References: <218633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218633#pullrequestreview-1329479895
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Even tho I haven't tested them, these changes seem sensible and I couldn't spot anything when going trough the nix code.

A simple (Adding and removing a dummy interface and logging these events into some file /tmp and some grepping out of that) module test (just ensuring the scripts are called to validate the somewhat dynamic script inclusion bit that needed a patch) would be quite nice, but not required for me.

Reviewed-by: e1mo <e1mo@users.noreply.github.com>
