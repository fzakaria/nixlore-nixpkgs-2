From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Wed, 05 Jul 2023 23:57:30 +0000
Message-ID: <241741.r1515528666@nixpkgs.nixlore.dev>
In-Reply-To: <241741@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#pullrequestreview-1515528666
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a few things I am uncertain about

- should we have ways to override build/check flags?
- should we allow overriding `-Drelease-safe` and `-Dcpu=baseline`?
	- this syntax seems to be changing in zig 0.11, should we wait for that instead?
- should things be implemented with hooks instead?
