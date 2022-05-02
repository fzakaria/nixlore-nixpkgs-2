From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: fix writing to `$HOME` directory
Date: Mon, 02 May 2022 14:17:49 +0000
Message-ID: <170892.c1114948045@nixpkgs.nixlore.dev>
In-Reply-To: <170892@nixpkgs.nixlore.dev>
References: <170892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170892#issuecomment-1114948045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This commit fix "homeless-shelter" bug that you sometimes get on local

That is not a bug. $HOME by default points to that none existing directory.
