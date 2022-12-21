From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gtk: backport fix for correctly render cursors
Date: Wed, 21 Dec 2022 14:48:48 +0000
Message-ID: <207100.c1361424648@nixpkgs.nixlore.dev>
In-Reply-To: <207100@nixpkgs.nixlore.dev>
References: <207100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207100#issuecomment-1361424648
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mass rebuild needs to target staging (to NOT ping lots of CODEOWNERS, please [follow this guide](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging) :bow:) 

The [patch](https://gitlab.gnome.org/GNOME/gtk/-/commit/3f1536632f682c355d0c3abe1afc80cf975c2cce) you cherry-picked is [later reverted](https://gitlab.gnome.org/GNOME/gtk/-/commit/89583c456ded8793ac6f95295411c6d0189f19e8) with the reason in [gtk#5388](https://gitlab.gnome.org/GNOME/gtk/-/issues/5388), I wonder if we should cherry-pick the other two revert commits in [gtk!5329](https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/5329) instead but I cannot test right now.


---

Edit: Ugh, too late. We probably want to encourage people marking PR as draft before doing rebase.
