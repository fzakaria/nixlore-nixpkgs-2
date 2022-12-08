From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Thu, 08 Dec 2022 22:22:24 +0000
Message-ID: <205190.rc1043879445@nixpkgs.nixlore.dev>
In-Reply-To: <205190@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1043879445
X-GitHub-Login: roberth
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

Context and Decision remind me of a format of parliamentary motions. You could succinctly summarize the most important positive argument(s) in between to make it complete.
```suggestion
Observing: Relative paths can have a leading `./` to indicate it being a relative path, this is generally not necessary for tools though

Considering: Paths should be as explicit, consistent and unambiguous as possible

Decision: Returned relative paths should always have a leading `./`
```
Might save a couple of `` clicks and bring a bit of order to the reasoning.
