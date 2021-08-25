From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.21.3+k3s1 -> 1.21.4+k3s1
Date: Wed, 25 Aug 2021 19:14:27 +0000
Message-ID: <135686.c905804262@nixpkgs.nixlore.dev>
In-Reply-To: <135686@nixpkgs.nixlore.dev>
References: <135686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135686#issuecomment-905804262
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On r-rmcgibbo:

* The `util-linux` suggestion here is not relevant. Because kubelet wants 'nsenter' from util-linux. So, ignore it.

* I have removed `git` parameter.
