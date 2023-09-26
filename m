From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bcachefs: 2023-06-28 -> 2023-09-22
Date: Tue, 26 Sep 2023 05:48:02 +0000
Message-ID: <256638.r1643387600@nixpkgs.nixlore.dev>
In-Reply-To: <256638@nixpkgs.nixlore.dev>
References: <256638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256638#pullrequestreview-1643387600
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Since the encryption issue in the VM test is an upstream issue, LGTM.
Might wanna update to https://github.com/koverstreet/bcachefs/commit/0a84850d91671606c6272fe4679e27dd68daf88e since apparently there was a lock leak.

Reviewed-by: Madouura <Madouura@users.noreply.github.com>
