From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-22.05] linux: disable WERROR by default
Date: Tue, 05 Jul 2022 21:52:50 +0000
Message-ID: <180270.c1175536738@nixpkgs.nixlore.dev>
In-Reply-To: <180270@nixpkgs.nixlore.dev>
References: <180270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180270#issuecomment-1175536738
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try building a 5.15 kernel and a 5.18 one in #180275 and let's skip staging.

It's impossible for a skip-error-flag to break packages that already builds.
