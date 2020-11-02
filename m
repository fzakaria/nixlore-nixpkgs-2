From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unit: 1.19.0 -> 1.20.0
Date: Mon, 02 Nov 2020 16:04:03 +0000
Message-ID: <102240.r521767968@nixpkgs.nixlore.dev>
In-Reply-To: <102240@nixpkgs.nixlore.dev>
References: <102240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102240#pullrequestreview-521767968
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Built OK on `linux x64`

Did very basic test of `unitd`
```
unitd --no-daemon --log /tmp/unit.log --state /tmp --control unix:/tmp/unit.sock
```
Result of `nixpkgs-review pr 102240` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- unit

Reviewed-by: stigtsp <stigtsp@users.noreply.github.com>
