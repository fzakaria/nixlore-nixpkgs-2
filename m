From: "jcs090218" <jcs090218@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] eask: init at 0.6.43
Date: Sun, 04 Sep 2022 06:36:30 +0000
Message-ID: <178053.c1236270986@nixpkgs.nixlore.dev>
In-Reply-To: <178053@nixpkgs.nixlore.dev>
References: <178053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178053#issuecomment-1236270986
X-GitHub-Login: jcs090218
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unless there is a good reason, we generally prefer Node packages to be added in our monolith Node file.

I have few questions,

1. I have planned to use deno in the future (not sure if this affect the decision making)
2. So we simply add it to [pkgs/development/node-packages/node-packages.json](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/node-packages.json). Some reference PRs I found:
  - https://github.com/NixOS/nixpkgs/pull/186921
  - https://github.com/NixOS/nixpkgs/pull/172883
3. Should I still add myself as a maintainer?

> Also, please follow the [Contributing](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) guidelines for formatting your commits.

I have tried rebase the previous commits into `1`. Does that work? It might be easier for me to create another PR? 😅 

---

Thank you very much for the review! ❤️ 🙏
