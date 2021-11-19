From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: YouTube tab crashes in recent Firefox (nixpkgs build only)
Date: Fri, 19 Nov 2021 23:35:44 +0000
Message-ID: <146382.c974540588@nixpkgs.nixlore.dev>
In-Reply-To: <146382@nixpkgs.nixlore.dev>
References: <146382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146382#issuecomment-974540588
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi 
For how to build `firefox` with debug symbols, see https://github.com/oxalica/nixpkgs/commit/98845456755e33ab0044286257a34eaf0dcddab3
I'm still working on this issue now and I'll make a PR about that later.

Note that you need to follow [Nix Wiki](https://nixos.wiki/wiki/Debug_Symbols#Packages_with_a_debug_output) and set environment `NIX_DEBUG_INFO_DIRS=/path/to/firefox-debug/lib/debug ` before starting `gcc` or `coredumpctl debug`.
