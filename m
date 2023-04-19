From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tensorflow-datasets
Date: Wed, 19 Apr 2023 01:30:00 +0000
Message-ID: <226947.c1514008536@nixpkgs.nixlore.dev>
In-Reply-To: <226947@nixpkgs.nixlore.dev>
References: <226947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226947#issuecomment-1514008536
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed that I was trying to build python310Packages.tensorflow-datasets, but it seems that apache-beam isn't even supported in python310Packages, so I'm trying to rebuild with python39Packages and will update this bug in a couple of hours (after tensorflowWithCude finishes compiling)
