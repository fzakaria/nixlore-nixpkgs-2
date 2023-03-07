From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nftables: add checkRuleset option
Date: Tue, 07 Mar 2023 15:53:05 +0000
Message-ID: <216531.c1458406793@nixpkgs.nixlore.dev>
In-Reply-To: <216531@nixpkgs.nixlore.dev>
References: <216531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216531#issuecomment-1458406793
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Overriding the stdenv surprisingly did not.

probably it was not applied to lklWithFirewall since that's a separate callPackage
