From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apache-airflow: 2.5.1 -> 2.6.0, remove from python3Packages
Date: Sun, 04 Jun 2023 12:42:09 +0000
Message-ID: <235081.c1575555208@nixpkgs.nixlore.dev>
In-Reply-To: <235081@nixpkgs.nixlore.dev>
References: <235081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235081#issuecomment-1575555208
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone will confirm that this actually _works_ for them, then I'll merge it and we can move forward.

We've missed 23.05 but arguably we haven't shipped a non-broken airflow in 23.05 yet so we couldn't be breaking anyone's stuff. We'd need to give airflow its own `python-daemon` in the backport because we wouldn't be able to introduce the bump to stable `python3Packages`.
