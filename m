From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GHA: add basic eval checks
Date: Tue, 06 Jul 2021 16:43:21 +0000
Message-ID: <129427.c874917265@nixpkgs.nixlore.dev>
In-Reply-To: <129427@nixpkgs.nixlore.dev>
References: <129427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129427#issuecomment-874917265
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed (temporarily) the two checks that take each 15GB and 19GB of memory.

Now the job takes 10min.

How about we add a boolean flag to the tarball build like `disableMemoryIntensiveChecks` that remove these two checks? These two are then run by ofborg anyway (and they don't depend on the system).
