From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: add nginx option
Date: Thu, 12 Oct 2023 09:34:30 +0000
Message-ID: <255776.c1759268322@nixpkgs.nixlore.dev>
In-Reply-To: <255776@nixpkgs.nixlore.dev>
References: <255776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255776#issuecomment-1759268322
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's newfstatat, and nginx wants to read $src/share/mediawiki/w$path
(instead of $src/share/mediawiki$path).  nginx URL rewrite always
confuses me so I'll leave the patching to you d-;
