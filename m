From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] commit format: add optional footer to indicate breaking changes
Date: Mon, 27 Dec 2021 20:54:07 +0000
Message-ID: <152358.rc775642936@nixpkgs.nixlore.dev>
In-Reply-To: <152358.rc775592710@nixpkgs.nixlore.dev>
References: <152358@nixpkgs.nixlore.dev> <152358.rc775592710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152358#discussion_r775642936
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -17,6 +17,8 @@ under the terms of [COPYING](COPYING), which is an MIT-like license.
>    (pkg-name | nixos/<module>): (from -> to | init at version | refactor | etc)
> 
>    (Motivation for change. Additional information.)
> +
> +  (breaks things: <A brief description of what breakage is introduced.>)

hmm, @joepie91 mentioned https://www.conventionalcommits.org/en/v1.0.0/
1 commit with a `BREAKING CHANGE:` footer already exists, and there are no other uses of that string
