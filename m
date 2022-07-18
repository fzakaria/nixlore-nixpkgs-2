From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: fix crashes by disabling pcre2 jit
Date: Mon, 18 Jul 2022 11:50:47 +0000
Message-ID: <181908.c1187193480@nixpkgs.nixlore.dev>
In-Reply-To: <181908@nixpkgs.nixlore.dev>
References: <181908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181908#issuecomment-1187193480
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems not to crash anymore. Performance impact on x86 should be minimal since hyperscan is used as well for regexes.
