From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Fri, 09 Dec 2022 21:13:32 +0000
Message-ID: <205190.rc1044846965@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1043879445@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1043879445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1044846965
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,177 @@
> [...]
> +Each subsection here contains a decision along with arguments and counter-arguments for (+) and against (-) that decision.
> +
> +### Leading dots for relative paths
> +[leading-dots]: #leading-dots-for-relative-paths
> +
> +Context: Relative paths can have a leading `./` to indicate it being a relative path, this is generally not necessary for tools though
> +
> +Decision: Returned relative paths should always have a leading `./`

Applied this format to all decisions
