From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8: fix darwin build
Date: Fri, 02 Sep 2022 01:37:11 +0000
Message-ID: <189222.c1234969377@nixpkgs.nixlore.dev>
In-Reply-To: <189222@nixpkgs.nixlore.dev>
References: <189222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189222#issuecomment-1234969377
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libv8 ruby gems are failing to build due to some dangling symlinks. I'll chase that one for a bit - not sure if that will need to be separate PR with fixes yet or not...
