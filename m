From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/editorconfig.yml: Don't use GitHub API for PR diff.
Date: Sat, 27 Nov 2021 22:44:23 +0000
Message-ID: <147625.c980801674@nixpkgs.nixlore.dev>
In-Reply-To: <147625@nixpkgs.nixlore.dev>
References: <147625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147625#issuecomment-980801674
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This caused ratelimits for large PRs (reformatting PRs)
> 
> Can you list some PRs where this happened?

Without the canceled EditorConfig jobs, then #147623 and #147608 would cause rate limiting.

It failed in #121490 [run](https://github.com/NixOS/nixpkgs/actions/runs/845014846) and #146798 [run](https://github.com/NixOS/nixpkgs/runs/4275322422).
