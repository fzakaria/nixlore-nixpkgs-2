From: "quyse" <quyse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Cjs upgrade
Date: Mon, 26 Oct 2020 10:38:28 +0000
Message-ID: <99008.c716461920@nixpkgs.nixlore.dev>
In-Reply-To: <99008@nixpkgs.nixlore.dev>
References: <99008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99008#issuecomment-716461920
X-GitHub-Login: quyse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gjs-1.66.0` of `leigh123linux/cjs` repo is a branch, not a tag, and there were a few commits to that branch since then. At the moment fresh fetching of `cjs` source is broken because of wrong `sha256`: it should be now `00a7zq5vvz65n18apdzqaai4pjzv26zybkxdspy17xcdyl9rk497`. `rev` should probably be pointed to a specific commit, not a branch?
