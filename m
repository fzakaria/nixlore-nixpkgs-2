From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] arangodb: 3.4.8 -> 3.10.0
Date: Sat, 08 Oct 2022 13:21:58 +0000
Message-ID: <194670.rc990641854@nixpkgs.nixlore.dev>
In-Reply-To: <194670.patch.f2585031bf96@nixpkgs.nixlore.dev>
References: <194670@nixpkgs.nixlore.dev> <194670.patch.f2585031bf96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194670#discussion_r990641854
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -192,6 +192,8 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
>  
>  - The `aws` package has been removed due to being abandoned by the upstream. It is recommended to use `awscli` or `awscli2` instead.
>  
> +- `arangodb` versions 3.3, 3.4, and 3.5 have been removed because they are at EOL upstream. The default is now 3.10.0.

We usually add a `throw` statement to `aliases.nix` for removed packages too.
