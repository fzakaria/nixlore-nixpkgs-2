From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mysql: harden default configuration
Date: Wed, 16 Feb 2022 23:02:48 +0000
Message-ID: <160310.c1042392833@nixpkgs.nixlore.dev>
In-Reply-To: <160310@nixpkgs.nixlore.dev>
References: <160310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160310#issuecomment-1042392833
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse The problem with `mysql_secure_installation` is that it's strictly interactive, and hacking around it seems more brittle than implementing needed hardening by ourselves.

I don't expect any issues with these commands actually -- I researched a little and they are considered quite a stable part of MySQL. Regardless, we will know for sure when it works or breaks with our automated tests, but alas, I couldn't make them work for me.
