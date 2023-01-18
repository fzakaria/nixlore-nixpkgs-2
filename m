From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] gitlab: 15.7.3 -> 15.7.5
Date: Wed, 18 Jan 2023 16:12:05 +0000
Message-ID: <211403.c1387326454@nixpkgs.nixlore.dev>
In-Reply-To: <211403@nixpkgs.nixlore.dev>
References: <211403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211403#issuecomment-1387326454
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GitLab warns to get this update ASAP https://about.gitlab.com/releases/2023/01/17/critical-security-release-gitlab-15-7-5-released/

Quoting from someone in the NixOS Gitlab maintainers channel:
There's actually not such a rush as you would expect. Our gitaly does not use its vendored git which is why the patch of the regular git package should fix the CVEs
