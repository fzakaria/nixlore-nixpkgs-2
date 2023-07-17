From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goawk: 1.23.3 -> 1.24.0
Date: Mon, 17 Jul 2023 19:10:19 +0000
Message-ID: <244015.r1533505360@nixpkgs.nixlore.dev>
In-Reply-To: <244015@nixpkgs.nixlore.dev>
References: <244015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244015#pullrequestreview-1533505360
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@SuperSandro2000 commit looks good to me, although if it's not a hassle, maybe [remove](https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293) the `rec` by moving `version` in a `let` block.

Reviewed-by: wahjava <wahjava@users.noreply.github.com>
