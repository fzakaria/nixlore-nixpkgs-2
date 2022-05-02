From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-modules/packages: Improve `checkFlags` handling
Date: Mon, 02 May 2022 08:27:23 +0000
Message-ID: <171177.c1114616187@nixpkgs.nixlore.dev>
In-Reply-To: <171177@nixpkgs.nixlore.dev>
References: <171177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171177#issuecomment-1114616187
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make this easier to test I'd prefer to narrow it to just `checkFlags` in this PR, can you drop `checkFlagsArray` and `return 0` please?

I'm happy do to `return 0` myself in another PR and `checkFlagsArray` can be submitted in another PR if we really want to add it.
