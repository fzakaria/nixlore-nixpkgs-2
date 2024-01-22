From: "nickdesaulniers" <nickdesaulniers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernel cannot be linked with the wrapped lld
Date: Mon, 22 Jan 2024 05:28:23 +0000
Message-ID: <242244.c1903285300@nixpkgs.nixlore.dev>
In-Reply-To: <242244@nixpkgs.nixlore.dev>
References: <242244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242244#issuecomment-1903285300
X-GitHub-Login: nickdesaulniers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably, the last thing to check is that all supported versions (according to process.rst) for both toolchains support that flag, then it can be added unconditionally. Otherwise `ld-option` make macro should be used.
