From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscan2pdf: add scanimage to PATH in wrapper
Date: Wed, 08 Jul 2020 07:03:36 +0000
Message-ID: <92619.r444463761@nixpkgs.nixlore.dev>
In-Reply-To: <92619@nixpkgs.nixlore.dev>
References: <92619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92619#pullrequestreview-444463761
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks a lot for making this change. I usually review applications by running them in a [bubblewrap](https://github.com/containers/bubblewrap). Since this doesn't expose environment variables and reveals only part of the filesystem, it helps finding implicit dependencies. With this change gscan2pdf runs without errors in the sandbox as well :tada:

Result of `nixpkgs-review pr 92619` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:
- gscan2pdf

Reviewed-by: danieldk <danieldk@users.noreply.github.com>
