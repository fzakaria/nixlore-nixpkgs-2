From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.path.difference: init
Date: Wed, 22 Mar 2023 14:09:38 +0000
Message-ID: <209375.c1479634419@nixpkgs.nixlore.dev>
In-Reply-To: <209375@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375#issuecomment-1479634419
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While working on other parts I'm noticing the need for a way to only get the `commonPrefix`, without requiring to specify attribute names. So I'm thinking of also having a function like
```
lib.path.commonPrefix :: [ Path ] -> Path
```

The meat of the code could be shared between the two functions, more thought needed
