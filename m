From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zig: builds for -march=native by default
Date: Sat, 04 Feb 2023 03:17:23 +0000
Message-ID: <185665.c1416645785@nixpkgs.nixlore.dev>
In-Reply-To: <185665@nixpkgs.nixlore.dev>
References: <185665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185665#issuecomment-1416645785
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Zig guarantees deterministic builds when the optimization mode is a release build rather than a debug build

Pretty sure this means that release builds are deterministic for the given target. It does not mean that release builds are portable by default.
