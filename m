From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: Fix `-Werror=int-conversion` build error on musl.
Date: Thu, 13 Aug 2020 14:13:38 +0000
Message-ID: <94207.c673503645@nixpkgs.nixlore.dev>
In-Reply-To: <94207@nixpkgs.nixlore.dev>
References: <94207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94207#issuecomment-673503645
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging so that mesa builds with musl.

There's still some discussion on the upstream PR https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/6121 of how debug-printing should work exactly for the musl `pthread_t`, but I think that's a detail that shouldn't block the build.
