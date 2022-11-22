From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Tue, 22 Nov 2022 14:17:42 +0000
Message-ID: <201027.c1323749257@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#issuecomment-1323749257
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Add `pkg-config` to the `nativeBuildInputs`. It has a hook that adds all included libraries to the search path.

I did that already, sadly the error stays the same :confused: https://github.com/NixOS/nixpkgs/compare/master...teutat3s:zhf/fluffychat#diff-b8a826e9eb66655fef059b3fde0f6dabaea8b1857d02a6c2b77bc9998605cfb5R48
