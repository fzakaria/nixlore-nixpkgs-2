From: "mcncm" <mcncm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.qutip: init at 4.5.2
Date: Wed, 11 Nov 2020 16:06:32 +0000
Message-ID: <103412.rc521464497@nixpkgs.nixlore.dev>
In-Reply-To: <103412.rc521206626@nixpkgs.nixlore.dev>
References: <103412@nixpkgs.nixlore.dev> <103412.rc521206626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103412#discussion_r521464497
X-GitHub-Login: mcncm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qutip/default.nix b/pkgs/development/python-modules/qutip/default.nix
> @@ -0,0 +1,65 @@
> +{ stdenv
> +, lib

Hi Sandro,

First-time contributor here. I take that to mean that `lib` is unused? Thanks for pointing that out! I admit to roughly pattern-matching against other pythonPackages, and easily could have done a thing or two without knowing why.

While you're taking a look at this PR, I have two other questions if that's all right:
1. The bot `grahamcofborg-eval` failed with the message, "This PR does not cleanly list package outputs after merging." What does that mean? What can I do to fix it?
2. It appears that this bot also doesn't like the maintainer name (`mcncm`, _i.e._ me) isn't in scope. Should it be an attribute of `maintainers`? Why is this building successfully for me if there's an undefined variable?

Thank you!
