From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Wed, 27 Oct 2021 15:47:57 +0000
Message-ID: <142602.c953060805@nixpkgs.nixlore.dev>
In-Reply-To: <142602@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#issuecomment-953060805
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sway still fails to build due to vala (you reopened that issue already, that's fine)

```/build/vala-0.54.1/compiler/valac: line 117: /build/vala-0.54.1/compiler/.libs/lt-valac: cannot execute binary file: Exec format error```.

But at least no new regressions in the jobset I'm looking at, so that's good.
