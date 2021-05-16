From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/check-meta: description may not end in period
Date: Sun, 16 May 2021 17:28:51 +0000
Message-ID: <123015.c841848647@nixpkgs.nixlore.dev>
In-Reply-To: <123015@nixpkgs.nixlore.dev>
References: <123015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123015#issuecomment-841848647
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, stupid question: will this also apply to external overlays?

Only if they set `checkMeta = true` or have somthing like ofborg checking them. See https://github.com/nixos/ofborg#running-meta-checks-locally.
