From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpine: 2.21 -> 2.23
Date: Wed, 12 Aug 2020 10:21:02 +0000
Message-ID: <95233.c672787457@nixpkgs.nixlore.dev>
In-Reply-To: <95233@nixpkgs.nixlore.dev>
References: <95233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95233#issuecomment-672787457
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jerith666 The backport should be targeted against release-20.03, not nixos-20.03. Direct merges into nixos-20.03 are not allowed since the stuff here must pass Hydra first. Sorry for the confusion.
