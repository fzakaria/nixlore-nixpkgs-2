From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/gitea: add cache option
Date: Sat, 15 May 2021 23:02:01 +0000
Message-ID: <108848.c841736876@nixpkgs.nixlore.dev>
In-Reply-To: <108848@nixpkgs.nixlore.dev>
References: <108848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108848#issuecomment-841736876
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to declare a type in a way that it can be a submodule with contents either like `cache.redis`, `cache.memcached` or `cache.memory`? Something similar to

```plain
cache = mkOption {
  type = myUnionType [ redisCache memcachedCache memory ];
};
```

where the list elements are the possible submodules.
