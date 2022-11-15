From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: fix smartcards (yubikeys) on Darwin
Date: Tue, 15 Nov 2022 13:12:11 +0000
Message-ID: <201314.c1315293778@nixpkgs.nixlore.dev>
In-Reply-To: <201314@nixpkgs.nixlore.dev>
References: <201314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201314#issuecomment-1315293778
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(This PR's commit was signed using gnupg built with this patch to the derivation; it works!)

In https://github.com/NixOS/nixpkgs/issues/155629#issuecomment-1064803257, @tylerlevine suggested that disabling CCID in `scdaemon.conf` caused Yubikey Manager commands like `ykman info` to fail. I cannot reproduce this; `ykman` appears to work correctly for me for both a Yubikey 4 and a Yubikey 5C.

CC: @mikroskeem @colemickens
