From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Mon, 12 Apr 2021 14:04:12 +0000
Message-ID: <119110.c817839796@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-817839796
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mohe2015 with this variant configuration:
> 
> ```
> ...
> redis:
>   hostname: '127.0.0.1'
>   port: 6379
>   socket: '/run/redis/redis.sock'
> ...
> ```
> 
> Not working connections to redis with socket. Needed clean hostname.

What about https://github.com/NixOS/nixpkgs/commit/6f4bc2d4724ecbe42b28eda4bb7f63ea3bbc43b5 combined with the other parts?
