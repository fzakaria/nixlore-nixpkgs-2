From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Automatically updated nixos channel pins
Date: Tue, 24 Oct 2023 02:49:35 +0000
Message-ID: <252057.c1776415635@nixpkgs.nixlore.dev>
In-Reply-To: <252057@nixpkgs.nixlore.dev>
References: <252057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252057#issuecomment-1776415635
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And indeed, this is also what GitHub's [`pull_request` workflow event](https://docs.github.com/en/actions/using-workflows/events-that-trigger-workflows#pull_request) also does by default: It checks out the merge commit between the _latest_ base branch commit and the PR head commit.

Woah, so if I click the "Rebase and Merge" button, which does not create a merge commit, CI for the next PR merged after that will ignore it?  That sounds crazy.
