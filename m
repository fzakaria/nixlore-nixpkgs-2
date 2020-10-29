From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria2: refactor to avoid python2 dependency
Date: Thu, 29 Oct 2020 11:22:25 +0000
Message-ID: <101978.c718684904@nixpkgs.nixlore.dev>
In-Reply-To: <101978@nixpkgs.nixlore.dev>
References: <101978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101978#issuecomment-718684904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uget gets pulled from cache for me so I can't check if it build or not but I suppose it should.

Edit: Now Uget builds after collecting nix store garbage. The persepolis build failure is unrelated to this PR.

```
error: can't copy 'man/persepolis.1.gz': doesn't exist or not a regular file
```

But this is fixed on master.
