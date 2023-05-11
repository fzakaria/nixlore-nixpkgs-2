From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuttcp: Fix build on darwin
Date: Thu, 11 May 2023 05:51:46 +0000
Message-ID: <231213.c1543377497@nixpkgs.nixlore.dev>
In-Reply-To: <231213@nixpkgs.nixlore.dev>
References: <231213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231213#issuecomment-1543377497
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be done with something like `makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];`? Using `gcc` on darwin is generally not a good idea.
