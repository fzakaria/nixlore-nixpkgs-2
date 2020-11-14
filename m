From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.hyperopt: 0.1.2 -> 0.2.5
Date: Sat, 14 Nov 2020 17:36:17 +0000
Message-ID: <103814.c727240188@nixpkgs.nixlore.dev>
In-Reply-To: <103814@nixpkgs.nixlore.dev>
References: <103814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103814#issuecomment-727240188
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for the record, Started to work on it.

Paperspace which is the only package to depend on it is transitioning to a new `gradient-cli` project. I try to replace on by the other, but it has very recent dependencies to `wheel` and `numpy`

I build locally it and will submit a PR, but will need to be careful to all the packages impacted
