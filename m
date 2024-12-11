From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Wed, 11 Dec 2024 21:58:12 +0000
Message-ID: <197885.c2537280674@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-2537280674
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @DerDennisOP , it was addressed in pull-request [ROCm/rocMLIR#1640](https://github.com/ROCm/rocMLIR/pull/1640) (issue [ROCm/rocMLIR#1620](https://github.com/ROCm/rocMLIR/issues/1620)), you may want use it.


> @DerDennisOP @AngryLoki i think you'll actually also need [ROCm/rocMLIR#1542](https://github.com/ROCm/rocMLIR/pull/1542) (closes [ROCm/rocMLIR#1500](https://github.com/ROCm/rocMLIR/issues/1500)). similar patch in a nearby file

Is there a plan to patch these things in upstream too? As far as I can see, the [hydro logs](https://hydra.nixos.org/build/278281553/nixlog/1/tail) show the same error as @DerDennisOP.
Would a general update to a newer version resolve this problem? Maybe updating everything to `6.2.4` or even `6.3.0` would be feasible.
