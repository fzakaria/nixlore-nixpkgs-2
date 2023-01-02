From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 22.2.4 -> 22.2.5
Date: Mon, 02 Jan 2023 17:25:21 +0000
Message-ID: <205423.c1369108317@nixpkgs.nixlore.dev>
In-Reply-To: <205423@nixpkgs.nixlore.dev>
References: <205423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205423#issuecomment-1369108317
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we backport this or a newer version of mesa into `release-22.11`? There's a really annoying [bug](https://gitlab.freedesktop.org/mesa/mesa/-/issues/7731) in 22.2.4 that affects the panfrost driver, which includes the pinebook pro.
