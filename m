From: "wilsonehusin" <wilsonehusin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonobuoy: 0.19.0 -> 0.20.0
Date: Mon, 11 Jan 2021 01:48:15 +0000
Message-ID: <106928.c757586180@nixpkgs.nixlore.dev>
In-Reply-To: <106928@nixpkgs.nixlore.dev>
References: <106928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106928#issuecomment-757586180
X-GitHub-Login: wilsonehusin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see the argument for full-zeros on the `rev`, but the product as is today has plenty of updates and I think there are values to keep the `rev`:
- minimize myself, as a maintainer, in making mistakes when sending updates to publish
- accidents in which (hopefully will never happen!) the git tag unexpectedly points to a different `rev`

More or less to hold myself accountable and provide transparency to users.

Appreciate the pointers! I'll be looking forward to the `rev-parse` feature to be available on `fetchFromGitHub` :smile:
