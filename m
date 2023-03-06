From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnote: 0.5.14 -> 0.5.16
Date: Mon, 06 Mar 2023 03:19:15 +0000
Message-ID: <219531.c1455380091@nixpkgs.nixlore.dev>
In-Reply-To: <219531@nixpkgs.nixlore.dev>
References: <219531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219531#issuecomment-1455380091
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build on aarch64-linux fails because `‘std::variant’ is only available from C++17 onwards`. This will be fixed once we move past GCC 9 but shouldn't block this update.
