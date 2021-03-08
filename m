From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gambit: refactor
Date: Mon, 08 Mar 2021 11:12:33 +0000
Message-ID: <113405.c792682887@nixpkgs.nixlore.dev>
In-Reply-To: <113405@nixpkgs.nixlore.dev>
References: <113405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113405#issuecomment-792682887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A substituteInPlace with an unmatched pattern got detected:
> substituteStream(): WARNING: pattern '/usr/local/opt/openssl@1.1/lib' doesn't match anything in file 'config.status'

I think we should take a look at this if this is a regression or can be dropped.
