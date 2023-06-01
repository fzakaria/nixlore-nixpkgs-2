From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.openldap: fix static build, mark as broken due failing tests
Date: Thu, 01 Jun 2023 11:38:41 +0000
Message-ID: <235270.c1571887019@nixpkgs.nixlore.dev>
In-Reply-To: <235270@nixpkgs.nixlore.dev>
References: <235270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235270#issuecomment-1571887019
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://bugs.openldap.org/show_bug.cgi?id=10056#c9 indicates this is a race condition in the test suite, so yes, we prefer the `doCheck` solution.
