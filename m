From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow-metadata: init at 1.5.0
Date: Thu, 06 Jan 2022 21:32:01 +0000
Message-ID: <153767.c1006949631@nixpkgs.nixlore.dev>
In-Reply-To: <153767@nixpkgs.nixlore.dev>
References: <153767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153767#issuecomment-1006949631
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela This is **not** a required dependency for JAX libs PRs so not assigning you as a reviewer (you had reviewed already quite a lot of PRs from me recently - thanks a lot for that, BTW!), but just in case you're interested / have free cycles - feel free to have a look :-)

The idea is to get `tensorflow-datasets` integrated as it provides the access to multiple datasets, but there are a couple of missing dependencies in `nixpkgs` ATM, `tensorflow-metadata` is one of them.
