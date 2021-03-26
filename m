From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.19.4+k3s2 -> 1.20.4+k3s1
Date: Fri, 26 Mar 2021 06:31:56 +0000
Message-ID: <114215.c807974271@nixpkgs.nixlore.dev>
In-Reply-To: <114215@nixpkgs.nixlore.dev>
References: <114215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114215#issuecomment-807974271
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I ran afoul of #8567 (leaveDotGit non-determinism); I should probably switch k3s to not use `leaveDotGit`. It'll require a bit more patching, but it's probably worth it.

For now, updated the hash.
