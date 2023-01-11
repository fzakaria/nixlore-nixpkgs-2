From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel_6: 6.0.0-pre.20220720.3 -> 6.0.0
Date: Wed, 11 Jan 2023 00:02:45 +0000
Message-ID: <206934.c1378055862@nixpkgs.nixlore.dev>
In-Reply-To: <206934@nixpkgs.nixlore.dev>
References: <206934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206934#issuecomment-1378055862
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes a mass rebuild on darwin so I'm reverting it. https://github.com/NixOS/nixpkgs/pull/210129

~23000 rebuilds across x86 and aarch64 darwin: https://gist.github.com/GrahamcOfBorg/7e0240eab852691d7fe699cca63da5e1
