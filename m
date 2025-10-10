From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: support for private repositories
Date: Fri, 10 Oct 2025 17:47:53 +0000
Message-ID: <176950.rc2421431592@nixpkgs.nixlore.dev>
In-Reply-To: <176950.r3325019250@nixpkgs.nixlore.dev>
References: <176950@nixpkgs.nixlore.dev> <176950.r3325019250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176950#discussion_r2421431592
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -875,6 +875,11 @@ This is used with GitLab repositories. It behaves similarly to `fetchFromGitHub`
>  
>  To use a specific GitLab instance, use `domain` (defaults to `"gitlab.com"`).
>  
> +Private repositories can be accessed by passing the argument `private = true`, and optionally setting a `varPrefix`. Credentials are then passed to `fetchFromGitLab` via environment variables in the Nix building process (nix-daemon in multi-user mode).

> via environment variables in the Nix building process (nix-daemon in multi-user mode).

What does this mean for nix-daemons not in multi-user mode? This could be made more clear (in what Nix setups is this feature not available in?)
