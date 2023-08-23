From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pkgs: add consideration for new packages
Date: Wed, 23 Aug 2023 09:43:48 +0000
Message-ID: <250352.rc1302763952@nixpkgs.nixlore.dev>
In-Reply-To: <250352.rc1299445083@nixpkgs.nixlore.dev>
References: <250352@nixpkgs.nixlore.dev> <250352.rc1299445083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250352#discussion_r1302763952
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -23,7 +23,20 @@ See the [CONTRIBUTING.md](../CONTRIBUTING.md) document for more general informat
> [...]
> +Each new package has a cost for the maintainers, Hydra and users downloading
> +Nixpkgs. Before adding a new package, please consider the following questions:
> +* Is the package ready for general use? For example, if the author(s) is/are working towards the first release, it is probably too early.
> +* Does the project have a license?
> +* How realistic is it that it will be used by other people?
> +* Are you going to maintain the package?
> +
> +If any of these questions' answer is no, then you should probably not add the

fixed in 7fae21eb99c81c2f3998db54509c6c81f6063003
