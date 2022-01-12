From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: Fix #154775, add test
Date: Wed, 12 Jan 2022 22:54:00 +0000
Message-ID: <154791.c1011522953@nixpkgs.nixlore.dev>
In-Reply-To: <154791@nixpkgs.nixlore.dev>
References: <154791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154791#issuecomment-1011522953
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What will happen in the case where `dns.bootstrap_dns` is defined, but `dns.bind_host` is not (or vice versa). If we know these settings are necessary for a minimally working config, does it make sense to assert both are present if `settings` is not empty?
