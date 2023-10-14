From: "mihaimaruseac" <mihaimaruseac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.tensorflow-bin: 2.13.0 -> 2.15.0
Date: Sat, 14 Oct 2023 21:43:40 +0000
Message-ID: <258546.c1763188671@nixpkgs.nixlore.dev>
In-Reply-To: <258546@nixpkgs.nixlore.dev>
References: <258546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258546#issuecomment-1763188671
X-GitHub-Login: mihaimaruseac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that due to some confusion, master branch now also have the pin:

https://github.com/tensorflow/tensorflow/blob/c8b5e2b0d9d91ff199a5eeb30ec2f5d33a5d92c6/tensorflow/tools/pip_package/setup.py#L92

Since 2.15 branch has been cut already, this likely means that TensorFlow 2.15 will suffer from the same problem.
