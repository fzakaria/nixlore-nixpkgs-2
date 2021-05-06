From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Small optimization
Date: Thu, 06 May 2021 08:33:28 +0000
Message-ID: <121875.r653108271@nixpkgs.nixlore.dev>
In-Reply-To: <121875@nixpkgs.nixlore.dev>
References: <121875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121875#pullrequestreview-653108271
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Simplification :+1: 

What you say about envs sounds about right. Those come from the extra lambda and envs don't weigh much, unlike the `{name,value}` garbage.

Reviewed-by: roberth <roberth@users.noreply.github.com>
