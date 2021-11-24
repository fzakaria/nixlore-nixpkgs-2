From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: add polling_condition
Date: Wed, 24 Nov 2021 19:15:15 +0000
Message-ID: <146905.rc756362986@nixpkgs.nixlore.dev>
In-Reply-To: <146905.rc756357838@nixpkgs.nixlore.dev>
References: <146905@nixpkgs.nixlore.dev> <146905.rc756357838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146905#discussion_r756362986
X-GitHub-Login: Synthetica9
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

I think it's pretty standard to have the unit be seconds for time if it's not specified...
