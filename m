From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sourcehut: fix #198478
Date: Tue, 01 Nov 2022 17:23:58 +0000
Message-ID: <198720.c1298864318@nixpkgs.nixlore.dev>
In-Reply-To: <198720@nixpkgs.nixlore.dev>
References: <198720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198720#issuecomment-1298864318
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is that `pyyaml` is not found as a dependency, but I don't know why it suddenly started failing because the dependency was added back in https://git.sr.ht/~sircmpwn/hub.sr.ht/refs/0.13.2.
