From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Small optimization
Date: Thu, 06 May 2021 08:33:14 +0000
Message-ID: <121875.r653108046@nixpkgs.nixlore.dev>
In-Reply-To: <121875@nixpkgs.nixlore.dev>
References: <121875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121875#pullrequestreview-653108046
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM :+1: 

Tests are also passing. I was a little confused because this would cause an error with `{ foo ? bar }: {}` in a module, but apparently that's also the case on 20.09, so it seems to be expected behavior.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
