From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-bin update disabler no longer functional
Date: Sun, 06 Mar 2022 15:20:01 +0000
Message-ID: <163019.c1059981975@nixpkgs.nixlore.dev>
In-Reply-To: <163019@nixpkgs.nixlore.dev>
References: <163019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163019#issuecomment-1059981975
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tracing policiesJson makes Nix (2.6.1) do something on a CPU for a while and then segfault... Repl works fine. Weird.

The problem seems to be in the wrapper, -unwrapped is fine!.
