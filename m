From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: Allow impure cache.
Date: Sat, 26 Sep 2020 11:05:22 +0000
Message-ID: <98813.c699480420@nixpkgs.nixlore.dev>
In-Reply-To: <98813@nixpkgs.nixlore.dev>
References: <98813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98813#issuecomment-699480420
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and potentially more incorrect PR submissions

Just to be clear I don't think this option should ever be used in nixpkgs. 

However there are cases where perfect purity are not worth the cost. This is why every CI system I am aware of except hydra has support for caching. Sure, it would be more correct if you built from source, but the time and resource cost isn't worth it.
