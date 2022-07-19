From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 7.0.3 -> 7.0.4
Date: Tue, 19 Jul 2022 06:59:29 +0000
Message-ID: <182044.r1042915573@nixpkgs.nixlore.dev>
In-Reply-To: <182044@nixpkgs.nixlore.dev>
References: <182044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182044#pullrequestreview-1042915573
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

- Built on x86_64-linux OK
- Tested basic usage of `redis-server` and `redis-cli` OK

Result of `nixpkgs-review pr 182044` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.pyres
- python39Packages.pyres

  10 packages built:

- baserow
- discourse
- discourseAllPlugins
- netbox
- python310Packages.django-redis
- python310Packages.python-redis-lock
- python39Packages.django-redis
- python39Packages.python-redis-lock
- redis
- suricata

Reviewed-by: stigtsp <stigtsp@users.noreply.github.com>
