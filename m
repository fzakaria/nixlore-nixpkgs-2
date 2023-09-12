From: "andres-nav" <andres-nav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bumblebee-status: init at 2.2.0
Date: Tue, 12 Sep 2023 16:08:21 +0000
Message-ID: <254772.c1716018415@nixpkgs.nixlore.dev>
In-Reply-To: <254772@nixpkgs.nixlore.dev>
References: <254772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254772#issuecomment-1716018415
X-GitHub-Login: andres-nav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, you need to separate the changes in two commits. One adding you as a maintiner, and the other one adding the package, see #233506. Also it is better to get the source code from Github in my opinion. For the tests, it is better to disable the tests that don't work, not all of them. And it should be alphabetically ordered in `all-packages`.
