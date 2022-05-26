From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.functorch: init at 0.1.1
Date: Thu, 26 May 2022 22:25:25 +0000
Message-ID: <174248.c1139111425@nixpkgs.nixlore.dev>
In-Reply-To: <174248@nixpkgs.nixlore.dev>
References: <174248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174248#issuecomment-1139111425
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, switched expecttest to use `fetchFromGitHub` thanks to https://github.com/ezyang/expecttest/issues/3 being resolved and disabled the functorch tests according to the guidance from https://github.com/pytorch/functorch/issues/835.

Everything builds and should be ready for review now!
