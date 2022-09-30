From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python27Packages.scandir: test failures on aarch64-darwin
Date: Fri, 30 Sep 2022 21:08:05 +0000
Message-ID: <156807.c1264025502@nixpkgs.nixlore.dev>
In-Reply-To: <156807@nixpkgs.nixlore.dev>
References: <156807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156807#issuecomment-1264025502
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. I was afraid this might be falling down on a difference between the stdenvs.

I guess just disabling the tests may be fine if it's only a test dependency (as in my resholve's case), though I imagine it would be causing real misbehavior if it's actually in use at runtime.
