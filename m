From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Automatically update nodePackages
Date: Sun, 14 Feb 2021 00:46:13 +0000
Message-ID: <112831.c778700707@nixpkgs.nixlore.dev>
In-Reply-To: <112831@nixpkgs.nixlore.dev>
References: <112831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112831#issuecomment-778700707
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably want to notify people when the PR is created, could cc them in the PR comment or add ` pkgs/development/node-packages/node-packages.nix ` to CODEOWNERS.

A failure notification like we have for [`merge-staging`](https://github.com/NixOS/nixpkgs/blob/b5c9a550b96b67d1f3338515fe826442f5d62881/.github/workflows/merge-staging.yml#L32-L40) may also be helpful.
