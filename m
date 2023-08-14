From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] Clean up contributing documentation
Date: Mon, 14 Aug 2023 11:46:36 +0000
Message-ID: <245243.rc1293359291@nixpkgs.nixlore.dev>
In-Reply-To: <245243.patch.de5a39f5e7d8@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev> <245243.patch.de5a39f5e7d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243#discussion_r1293359291
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -157,30 +157,52 @@ branch allows the Hydra operators to batch groups of commits to
> [...]
> +    merge master id:"automatic  "
> +    checkout staging
> +    merge staging-next id:"automatic   "
> +
> +    checkout staging-next
> +    commit id:"fixup "
> +    checkout master
> +    merge staging-next type:HIGHLIGHT id:"manual (PR)"

Really nice diagram, much clearer. Thanks!
