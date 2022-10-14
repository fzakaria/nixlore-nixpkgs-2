From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.nscd: init, remove nixosTests.resolv
Date: Fri, 14 Oct 2022 09:19:37 +0000
Message-ID: <194916.c1278728650@nixpkgs.nixlore.dev>
In-Reply-To: <194916@nixpkgs.nixlore.dev>
References: <194916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194916#issuecomment-1278728650
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, the `getent' ahosts _gateway` fails, but only when run via the non-interactive test runner, from the test script, and only on aarch64. :thinking: 

It's especially confusing because the other requests before, including those for dynamic user support do work, and because it also works fine when querying manually via `driverInteractive`.
