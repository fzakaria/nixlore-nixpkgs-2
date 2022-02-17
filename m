From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mysql: harden default configuration
Date: Thu, 17 Feb 2022 03:29:30 +0000
Message-ID: <160310.c1042537796@nixpkgs.nixlore.dev>
In-Reply-To: <160310@nixpkgs.nixlore.dev>
References: <160310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160310#issuecomment-1042537796
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As someone who wants to remove the `ensureUsers` and `ensureDatabases` options *personally* these added options aren't something I think are a great idea... options like these can sometimes trick users into thinking that NixOS is doing something reproducible when in fact it is not.

I'll clarify that I don't think these 2 new options will create something that isn't reproducible, but instead will contribute to people thinking `ensureUsers` and `ensureDatabases` like options are reproducible. But this is just my opinion... so take it or leave it.
