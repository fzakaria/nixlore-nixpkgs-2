From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent dhcpcd update breaks dhcpcd if Graphene's hardened_malloc is used
Date: Wed, 22 Dec 2021 15:10:52 +0000
Message-ID: <151696.c999647027@nixpkgs.nixlore.dev>
In-Reply-To: <151696@nixpkgs.nixlore.dev>
References: <151696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151696#issuecomment-999647027
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested on an arm64 machine with non-hardened kernel, works fine. also tested with `kernel.unprivileged_bpf_disabled = 1` sysctl set as in the linked configs, also worked. that's the only explicitly set sysctl that stood out as possibly related, the others don't look like dhcpcd would be affected by them.
