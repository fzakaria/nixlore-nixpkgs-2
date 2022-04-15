From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinegrow: fix download link
Date: Fri, 15 Apr 2022 11:44:39 +0000
Message-ID: <168776.c1100058189@nixpkgs.nixlore.dev>
In-Reply-To: <168776@nixpkgs.nixlore.dev>
References: <168776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168776#issuecomment-1100058189
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can we use `fetchFromGitHub`?

I don't believe so. The repo only contains a Readme. The distribution is available as a release artifact. AFAIK `fetchFromGitHub` doesn't fetch that.
