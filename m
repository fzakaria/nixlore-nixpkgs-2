From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: make sure to not mix python versions
Date: Thu, 09 Feb 2023 15:23:41 +0000
Message-ID: <190560.c1424364469@nixpkgs.nixlore.dev>
In-Reply-To: <190560@nixpkgs.nixlore.dev>
References: <190560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190560#issuecomment-1424364469
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't know that `python3.pkgs` didn't work with splicing, we should probably fix that, but switching to `python3Packages.python` should do for now
