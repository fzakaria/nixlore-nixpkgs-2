From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make cudatoolkit 11.x and cudnn 8.x the default major versions [WIP]
Date: Tue, 22 Mar 2022 01:37:09 +0000
Message-ID: <164820.c1074595437@nixpkgs.nixlore.dev>
In-Reply-To: <164820@nixpkgs.nixlore.dev>
References: <164820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164820#issuecomment-1074595437
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So a default bump to cudnn 8 would need to be paired with a default bump to cuda 11. Is that something we want to do? Or should I look at [cudnn 7.6 with cudatoolkit 10.2](https://github.com/NixOS/nixpkgs/compare/master...rehno-lindeque:cudnn-7.6-cudatoolkit-10.2) instead?

I'd say let's get the pytorch stuff merged first, and then worry about cudnn/cudatoolkit second. There's no need for pytorch to necessarily require the default cudnn/cudatoolkit versions. For better or worse it looks like https://github.com/NixOS/nixpkgs/commit/5446ad857a9aecc5813d2925ecf90b10ad73f013 already circumvented a PR to update the pytorch source build to 1.11.0, but `pytorch-bin` will also require an update.
