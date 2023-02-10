From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] wayland-scanner: split from wayland
Date: Fri, 10 Feb 2023 21:54:40 +0000
Message-ID: <214906.c1426389340@nixpkgs.nixlore.dev>
In-Reply-To: <214906@nixpkgs.nixlore.dev>
References: <214906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214906#issuecomment-1426389340
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've submitted patches to the following upstreams to make this work:

- [x] [extra-cmake-modules](https://invent.kde.org/frameworks/extra-cmake-modules/-/merge_requests/336)
- [x] [waffle](https://gitlab.freedesktop.org/mesa/waffle/-/merge_requests/121)

I'll keep going with trying to identify packages that will need to have their dependencies adjusted, to try to identify any more that will need fixes, but before undrafting I'll wait a bit for the upstreams to hopefully accept my patches so I can fetch them from a stable commit hash here.
