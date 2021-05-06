From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: pass specialArgs to modules
Date: Thu, 06 May 2021 23:22:19 +0000
Message-ID: <121870.r653968670@nixpkgs.nixlore.dev>
In-Reply-To: <121870@nixpkgs.nixlore.dev>
References: <121870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121870#pullrequestreview-653968670
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks pretty harmless.

It's sad that this is `eval-config` instead of a submodule. Didn't someone try that? I'll assume it wasn't feasible for legacy reasons.

So this is the pragmatic incremental fix. :+1:

Reviewed-by: roberth <roberth@users.noreply.github.com>
