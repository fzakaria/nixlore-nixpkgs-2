From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discourse: 2.8.0.beta9 -> 2.8.0.beta10; update plugins
Date: Thu, 23 Dec 2021 09:37:39 +0000
Message-ID: <151650.r839172048@nixpkgs.nixlore.dev>
In-Reply-To: <151650@nixpkgs.nixlore.dev>
References: <151650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151650#pullrequestreview-839172048
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me! I noticed that the build failed on `aarch64-linux`, so I added two updates. One to fix the build and the other to make the tests work when running on a remote builder of a different architecture.

Reviewed-by: talyz <talyz@users.noreply.github.com>
