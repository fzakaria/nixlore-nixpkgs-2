From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tensorflow: update to 2.3.0
Date: Tue, 08 Sep 2020 17:09:26 +0000
Message-ID: <95824.c689016818@nixpkgs.nixlore.dev>
In-Reply-To: <95824@nixpkgs.nixlore.dev>
References: <95824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95824#issuecomment-689016818
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tensorflow_1 should still be removed because its broken (numpy version) and can't be fixed

I made a PR to mark `tensorflow(-bin)?_1` broken, https://github.com/NixOS/nixpkgs/pull/96288. We should then probably check which packages that depend on Tensorflow 1 have an upgrade path to Tensorflow 2. Though that would be easier to do if this PR is finished and then merged.
