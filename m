From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson.setupHook: prefer meson commands over ninja
Date: Tue, 31 Jan 2023 22:41:48 +0000
Message-ID: <213845.c1411169854@nixpkgs.nixlore.dev>
In-Reply-To: <213845@nixpkgs.nixlore.dev>
References: <213845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213845#issuecomment-1411169854
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v2:

- Drop `mesonBuildPhase`.
- Move phase overrides into `mesonConfigurePhase` to avoid setup hook ordering problems.
- Don't set `TERM=dumb` for check/install (which ends up being not at all since we dropped `mesonBuildPhase`).
- Fix the flags typos noticed by @jtojnar.

I'll do another test build through qemu_kvm, but once review has settled down because it takes a long time.
