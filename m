From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.coreutils-musl: change pname to not break `nix-env`
Date: Mon, 09 Oct 2023 09:03:46 +0000
Message-ID: <259934.r1664008201@nixpkgs.nixlore.dev>
In-Reply-To: <259934@nixpkgs.nixlore.dev>
References: <259934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259934#pullrequestreview-1664008201
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I didnt realise nix-env would just recurse into other package sets but I guess thats how it can grab things that only live under pythonPackages without needing the prefix

LGTM

Is it worth also adding the optionalAttrs PR or no as this is very much opt-in only now?

Reviewed-by: 06kellyjac <06kellyjac@users.noreply.github.com>
