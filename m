From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim: Fix install phase parallelism and harden against future failures
Date: Mon, 24 Apr 2023 13:58:39 +0000
Message-ID: <227677.r1398068015@nixpkgs.nixlore.dev>
In-Reply-To: <227677@nixpkgs.nixlore.dev>
References: <227677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227677#pullrequestreview-1398068015
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change looks good (and the branch now builds for me).

However, since AFAICS this is not fixing a regression on staging (but a problem on master), it should be targeting `staging` rather than `staging-next`, right? (https://nixos.org/manual/nixpkgs/unstable/#submitting-changes-commit-policy)
