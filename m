From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sssd: Add secrets handling
Date: Fri, 01 Oct 2021 17:26:59 +0000
Message-ID: <139466.c932421382@nixpkgs.nixlore.dev>
In-Reply-To: <139466@nixpkgs.nixlore.dev>
References: <139466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139466#issuecomment-932421382
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The first problem I see is that envsubst expand empty (or missing) variables, this may not do what you want: in particular it can expand something that isn't a variable if the file contains a literal $. Is this a valid concern?

I am aware of that. As I am not a heavy user of sssd myself (only use it for the LDAP part), I don't think the `$` is used anywhere else in the config (but I'm not entirely sure).

I originally thought about converting the configuration to an attribute set, too as @aanderse suggested, but I thought it would better fit into a separate PR.
