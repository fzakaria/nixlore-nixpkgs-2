From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] nixos/dmidecode: added recommended patches
Date: Thu, 10 Sep 2020 20:40:22 +0000
Message-ID: <97686.r486293724@nixpkgs.nixlore.dev>
In-Reply-To: <97686@nixpkgs.nixlore.dev>
References: <97686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97686#pullrequestreview-486293724
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Base branch should be `release-20.09`, not `nixos-20.09` and please remove the unrelated commit.

Also please follow [CONTRIBUTING.md#backporting-changes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#backporting-changes) and use `git cherry-pick -x`.
