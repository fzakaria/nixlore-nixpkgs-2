From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/{sway,cage,cagebreak}: Fix the tests on aarch64-linux
Date: Thu, 27 May 2021 19:12:00 +0000
Message-ID: <124688.c849874340@nixpkgs.nixlore.dev>
In-Reply-To: <124688@nixpkgs.nixlore.dev>
References: <124688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124688#issuecomment-849874340
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Synthetica9 oops, nvm, I've just realized that `pkgsi686Linux.nixosTests.sway` works and can confirm that this PR doesn't break the test on `i686-linux`. So I guess `handleTest` makes sense?
