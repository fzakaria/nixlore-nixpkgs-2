From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add support for local project references
Date: Mon, 13 Dec 2021 11:37:05 +0000
Message-ID: <150066.c992375990@nixpkgs.nixlore.dev>
In-Reply-To: <150066@nixpkgs.nixlore.dev>
References: <150066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150066#issuecomment-992375990
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ezemtsov Do derivations passed as (local) dependencies need to have `packNupkg = true` in order for this to work?
