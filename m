From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation for `boot.loader.timeout` doesn't match behavior in `iso-image.nix`
Date: Sun, 14 Jul 2024 14:16:46 +0000
Message-ID: <207289.c2227365243@nixpkgs.nixlore.dev>
In-Reply-To: <207289@nixpkgs.nixlore.dev>
References: <207289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207289#issuecomment-2227365243
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CyberShadow yes, it looks like you're right -- I should have done more dd.

https://github.com/NixOS/nixpkgs/pull/207290 should probably be reverted (or possibly just `s/35996/0/`).

Opened https://github.com/NixOS/nixpkgs/issues/327122
