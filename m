From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improve spaCy checks
Date: Tue, 18 Aug 2020 18:10:38 +0000
Message-ID: <95762.r469705189@nixpkgs.nixlore.dev>
In-Reply-To: <95762@nixpkgs.nixlore.dev>
References: <95762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95762#pullrequestreview-469705189
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM
runs on both python3 interpreters

```
$ nix build -f ./nixpkgs/ python3Packages.spacy.tests python37Packages.spacy.tests
$
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
