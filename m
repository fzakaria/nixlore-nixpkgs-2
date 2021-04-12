From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Mon, 12 Apr 2021 18:35:06 +0000
Message-ID: <119110.c818037008@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-818037008
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With
>
> ```
>   createLocally = true;
>   enableUnixSocket = false;
> ```
>
> and
>
> ```
>   createLocally = true;
>   enableUnixSocket = false;
>   port = 1234;
> ```
>
> Output error:
>
> ```
> Failed assertions:
> - <option>services.peertube.redis.host</option> and <option>services.peertube.redis.port</option> needs to be set if <option>services.peertube.redis.enableUnixSocket</option> is not enabled.
> ```
You would need to use all of my `default`s in
https://github.com/Izorkin/nixpkgs/commit/b6cde492b74ac4b39a01b6f6e148c71c5618d8d6 then it **should** work.
