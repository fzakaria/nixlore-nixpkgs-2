From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autobrr: add package/module/test for the application autobrr
Date: Mon, 17 Jul 2023 09:47:12 +0000
Message-ID: <239107.c1637723289@nixpkgs.nixlore.dev>
In-Reply-To: <239107@nixpkgs.nixlore.dev>
References: <239107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239107#issuecomment-1637723289
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@borgstad Brilliant work! Fingers crossed this gets merged soon.

Wrt the generated `package-lock.json`, there is a [pnpm-lock.yaml](https://github.com/autobrr/autobrr/blob/develop/web/pnpm-lock.yaml) in the repo. It might be a good idea to use something like [pnpm-lock-export](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/web/pnpm-lock-export) for generating a `package-lock.json` during build if possible, I think?
