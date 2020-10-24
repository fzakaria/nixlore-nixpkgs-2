From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreswan: Unbreak the package
Date: Sat, 24 Oct 2020 18:15:58 +0000
Message-ID: <101543.r516296797@nixpkgs.nixlore.dev>
In-Reply-To: <101543@nixpkgs.nixlore.dev>
References: <101543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101543#pullrequestreview-516296797
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the ping, yeah I think removing darwin from platforms is the right call. There are a ton of linux-only dependencies beyond iproute2, and the upstream project only claims to support linux.

Builds for me on linux. Is there a command I can run to verify the fix is working?

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
