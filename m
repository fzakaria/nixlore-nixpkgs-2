From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: fix type of certificate options
Date: Mon, 21 Aug 2023 01:52:16 +0000
Message-ID: <250430.r1586057448@nixpkgs.nixlore.dev>
In-Reply-To: <250430@nixpkgs.nixlore.dev>
References: <250430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250430#pullrequestreview-1586057448
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

These two types are changed by @Ralith in https://github.com/NixOS/nixpkgs/pull/16239 without providing the reason.

Personally, I think `path` is better because it gives users more choices.

>  Is this considered a breaking change?

No.  You can still use string for path type.

Reviewed-by: jian-lin <jian-lin@users.noreply.github.com>
