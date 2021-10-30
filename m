From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.elasticsearch: 7.13.1 -> 7.15.1
Date: Sat, 30 Oct 2021 16:26:10 +0000
Message-ID: <143774.r793584571@nixpkgs.nixlore.dev>
In-Reply-To: <143774@nixpkgs.nixlore.dev>
References: <143774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143774#pullrequestreview-793584571
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/143774

4 packages failed to build:
mailman-web python38Packages.hyperkitty python38Packages.mailman-web python39Packages.hyperkitty

10 packages built:
archivy elasticsearch-curator python38Packages.elasticsearch python38Packages.elasticsearch-dsl python38Packages.flask_elastic python38Packages.parsedmarc python39Packages.elasticsearch python39Packages.elasticsearch-dsl python39Packages.flask_elastic python39Packages.parsedmarc
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
