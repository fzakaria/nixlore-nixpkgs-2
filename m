From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: init 1.27.1+k3s1; add 'builder' abstraction to allow 1.26 + 1.27 to share code
Date: Sat, 08 Jul 2023 12:19:41 +0000
Message-ID: <232963.c1627205624@nixpkgs.nixlore.dev>
In-Reply-To: <232963@nixpkgs.nixlore.dev>
References: <232963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232963#issuecomment-1627205624
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius The current status I believe is:

|  | 23.05 | unstable
|-|----------|--------------
|**1.26** | insecure, pending [this PR](https://github.com/NixOS/nixpkgs/pull/239030) + backport     | insecure, pending the aforementioend PR
| **1.27** |  not present    | up to date at [1.27.3](https://github.com/NixOS/nixpkgs/pull/241796) |

I haven't been given a commit bit to merge PRs myself yet, so k3s security is at the mercy of other maintainers taking time to merge relevant update PRs.
