From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] duckdb: run unit tests
Date: Sun, 01 May 2022 22:42:50 +0000
Message-ID: <171142.c1114354905@nixpkgs.nixlore.dev>
In-Reply-To: <171142@nixpkgs.nixlore.dev>
References: <171142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171142#issuecomment-1114354905
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting
```
  export DYLD_LIBRARY_PATH="$out/lib:$DYLD_LIBRARY_PATH"
```

before starting the tests solves it for me.
