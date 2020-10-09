From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-corporal: init at 2.0.1
Date: Fri, 09 Oct 2020 22:45:05 +0000
Message-ID: <99074.c706432073@nixpkgs.nixlore.dev>
In-Reply-To: <99074@nixpkgs.nixlore.dev>
References: <99074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99074#issuecomment-706432073
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build works, but running it I get:
```
---------------------------------------------------------- [ Version:  ]
GitCommit:
GitBranch:
GitState:
GitSummary:
BuildDate:
```

I think it would be a good idea to try to make sure this includes at least the git commit and/or version (not the build date though, because that's impure).
