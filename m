From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: init module and test
Date: Tue, 17 Aug 2021 17:32:20 +0000
Message-ID: <128201.r732044559@nixpkgs.nixlore.dev>
In-Reply-To: <128201@nixpkgs.nixlore.dev>
References: <128201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128201#pullrequestreview-732044559
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Overall looks good, although I'm not the best about systemd usage.

This can be improved in later PRs, if I missed something

failure is a false positive:
```
https://github.com/NixOS/nixpkgs/pull/128201

1 package blacklisted:
tests.nixos-functions.nixos-test

1 package failed to build:
nixos-install-tools
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
