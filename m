From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: Add an abstraction to fetch Go modules
Date: Fri, 04 Jun 2021 13:38:07 +0000
Message-ID: <124993.c854730851@nixpkgs.nixlore.dev>
In-Reply-To: <124993@nixpkgs.nixlore.dev>
References: <124993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124993#issuecomment-854730851
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for my delayed reply.
+1 for documenting this but I later discovered that fetching Go modules via the "hack" described in my previous comment isn't required for `android-tools` so unfortunately I cannot verify that https://github.com/primeos/nixpkgs/commit/b12e2e6db2deeead032728ce8dd2a0b7b8847900 really works as expected (the fetching does seem to work, at least the files where there but I'm not sure if the `postPatch` and `GOFLAGS` part is enough and what the limitations are).

Ideally we'd have an example package that requires fetching Go modules and uses this approach.
