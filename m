From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/knot: systemd hardening
Date: Sat, 04 Dec 2021 12:45:54 +0000
Message-ID: <148543.c986021767@nixpkgs.nixlore.dev>
In-Reply-To: <148543@nixpkgs.nixlore.dev>
References: <148543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148543#issuecomment-986021767
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not familiar with most of these hardening restrictions. Generally I suspect there will be some risk that with different configuration (or after major update) users might experience unexpected breakage.

I think the only risky one here is the system call filter. Most of the other options seems like something very fishy would go on if knot suddenly tries create namespaces or devices for example. In fact we should actually suggest upstream to adopt most of these options.
