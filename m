From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnvBubblewrap: allow being passed 'pname'
Date: Mon, 25 Sep 2023 14:19:57 +0000
Message-ID: <257122.r1642279845@nixpkgs.nixlore.dev>
In-Reply-To: <257122@nixpkgs.nixlore.dev>
References: <257122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257122#pullrequestreview-1642279845
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nix expression language weirdness strikes again; of course argument defaults aren't present in `@args`...

The reason this wasn't caught earlier is that we explicitly set `name = null` in the only user of `pname` for buildFHSEnv.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
