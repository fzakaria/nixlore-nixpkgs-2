From: "djanatyn" <djanatyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remctl: init at 3.17
Date: Tue, 10 May 2022 17:16:43 +0000
Message-ID: <110336.c1122663710@nixpkgs.nixlore.dev>
In-Reply-To: <110336@nixpkgs.nixlore.dev>
References: <110336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110336#issuecomment-1122663710
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @invokesus and @SuperSandro2000, I was looking at `remctl` with @violetbp.

I pushed https://github.com/djanatyn/nixpkgs/commit/056522232324143066efe503a10cfb87ec6dde57 (on top of previous commits) addressing some of the review comments - feel free to pull those changes in for this PR.

> Can you try patching the dependency out and see if it still works?

The package builds successfully after removing `pytestrunner` from `setup.py` with a patch.
