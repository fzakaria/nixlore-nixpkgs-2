From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent dhcpcd update breaks dhcpcd if Graphene's hardened_malloc is used
Date: Sun, 30 Jan 2022 17:47:48 +0000
Message-ID: <151696.c1025193995@nixpkgs.nixlore.dev>
In-Reply-To: <151696@nixpkgs.nixlore.dev>
References: <151696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151696#issuecomment-1025193995
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly, though it seems kinda non-ideal to disable privsep on the "hardened" system. I'm wondering if it would be simple to either wrap the `dhcpcd` binary with a known-working malloc or.. statically build a working malloc into the binary?
