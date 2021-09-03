From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitaly: Fix gitaly-git2go binary name
Date: Fri, 03 Sep 2021 11:14:23 +0000
Message-ID: <136569.r745994448@nixpkgs.nixlore.dev>
In-Reply-To: <136569@nixpkgs.nixlore.dev>
References: <136569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136569#pullrequestreview-745994448
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Unfortunately this does not fix the issue yet: The binary is now named `gitaly-git2go-14.2.1`, but gitaly still tries to call `gitaly-git2go-`.
