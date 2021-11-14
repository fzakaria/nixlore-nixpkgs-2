From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: Fix shellcheck lint
Date: Sun, 14 Nov 2021 03:00:45 +0000
Message-ID: <145830.rc748790897@nixpkgs.nixlore.dev>
In-Reply-To: <145830@nixpkgs.nixlore.dev>
References: <145830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145830#discussion_r748790897
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.pre-commit-config.yaml b/.pre-commit-config.yaml
> @@ -0,0 +1,9 @@
> +# Configuration file for pre-commit (https://pre-commit.com/).
> +# Please run `pre-commit run --all-files` when adding or changing entries.
> +
> +repos:
> +-   repo: https://github.com/koalaman/shellcheck-precommit
> +    rev: 81c4cafc55d9f3da32b88aaad05ffb50a52ddfb2 # v0.8.0

FYI, the idea is to use the commit ID rather than the version tag to ensure reproducibility.
