From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/captive-browser: make it work without a fixed interface
Date: Tue, 20 Oct 2020 15:31:19 +0000
Message-ID: <99355.c712938117@nixpkgs.nixlore.dev>
In-Reply-To: <99355@nixpkgs.nixlore.dev>
References: <99355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99355#issuecomment-712938117
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch of the quoting @volth - we now quote individually. We could definitely inline the `iface` stuff but it just looks a lot neater (IMHO) without. You feel strongly about this? Another option is additional comments of course.

`nixpkgs-fmt` has made this PR a lot noisier than it otherwise should be so here is a link to it with white space changes ignored: https://github.com/NixOS/nixpkgs/pull/99355/files?w=1

I'll try this out tomorrow morning where I know I'll be exposed to a portal.
