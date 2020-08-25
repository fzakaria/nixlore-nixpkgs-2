From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: use buildFHSUserEnv to avoid crashing
Date: Tue, 25 Aug 2020 10:44:14 +0000
Message-ID: <96246.c679949019@nixpkgs.nixlore.dev>
In-Reply-To: <96246@nixpkgs.nixlore.dev>
References: <96246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96246#issuecomment-679949019
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(the only place in the binary wget is referenced is in code that looks like it corresponds to this part of CEF: https://chromium.googlesource.com/chromium/src/+/470748ce474f8fce7a566eb570021273c88d04c0/components/crash/app/breakpad_linux.cc#1086
