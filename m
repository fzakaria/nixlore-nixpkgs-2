From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Fri, 09 Dec 2022 21:13:17 +0000
Message-ID: <205190.rc1044846822@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1043871571@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1043871571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1044846822
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,177 @@
> [...]
> +  - :heavy_plus_sign: We don't need to return the same result though
> +
> +
> +
> +### Representation of the current directory
> +[curdir]: #representation-of-the-current-directory
> +
> +Context: The current directory can be represented with `.` or `./` or `./.`

Applied this with "base directory"
