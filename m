From: "SemMulder" <SemMulder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.clion: `$LD_LIBRARY_PATH` leaks into projects as path to search libraries to link
Date: Fri, 15 Apr 2022 07:37:09 +0000
Message-ID: <141593.c1099931893@nixpkgs.nixlore.dev>
In-Reply-To: <141593@nixpkgs.nixlore.dev>
References: <141593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141593#issuecomment-1099931893
X-GitHub-Login: SemMulder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm, this is an issue when using per-project environments which are on a different channel than my systems'. Shouldn't the "internals" be patched using e.g. `autopatchelf` instead?
