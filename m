From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: add vendorHash
Date: Thu, 28 Jul 2022 23:42:26 +0000
Message-ID: <183520.r1054867191@nixpkgs.nixlore.dev>
In-Reply-To: <183520@nixpkgs.nixlore.dev>
References: <183520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183520#pullrequestreview-1054867191
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I'd started working on this a while back but never got around to finishing it.

Can we set a default hash type so `vendorHash = "";` doesn't do this: `error: empty hash requires explicit hash type`?
