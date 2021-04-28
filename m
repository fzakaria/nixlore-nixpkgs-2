From: "hannesweisbach" <hannesweisbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapQtAppsHook broken on macOS
Date: Wed, 28 Apr 2021 06:57:27 +0000
Message-ID: <102044.c828198172@nixpkgs.nixlore.dev>
In-Reply-To: <102044@nixpkgs.nixlore.dev>
References: <102044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102044#issuecomment-828198172
X-GitHub-Login: hannesweisbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know. patchelf itself probably isn't needed itself, only the fixup/wrap in paths. However, I'm not really qualified to give an answer.

I also don't have/use nix anymore. While its proposition was good, it was just too time consuming to get stuff working on macOS (compile time-wise, bug finding-wise and getting feedback on patches on issues).
