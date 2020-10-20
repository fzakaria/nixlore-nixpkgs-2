From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 95: wordpress-5.5.1: 1 advisory [8.8]
Date: Tue, 20 Oct 2020 13:49:35 +0000
Message-ID: <101172.c712865038@nixpkgs.nixlore.dev>
In-Reply-To: <101172@nixpkgs.nixlore.dev>
References: <101172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101172#issuecomment-712865038
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`find $(nix-build '<nixpkgs>' -A wordpress) | grep elementor` returns nothing, so we probably don't.
