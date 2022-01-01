From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: add polling_condition
Date: Sat, 01 Jan 2022 22:07:18 +0000
Message-ID: <146905.rc777142615@nixpkgs.nixlore.dev>
In-Reply-To: <146905.rc756357838@nixpkgs.nixlore.dev>
References: <146905@nixpkgs.nixlore.dev> <146905.rc756357838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146905#discussion_r777142615
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -313,3 +315,52 @@ repository):
> [...]
> +
> +`every`
> +
> +:
> +    specifies how often (in seconds) the condition should be polled:
> +
> +    ```py
> +    @polling_condition(every=10)

I've seen milliseconds and microseconds be the unit for sleep or other time intervals.
Explicit is good. Code that's optimized for reading/understanding is much more pleasant to debug.
