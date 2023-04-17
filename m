From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octaveFull: 8.1.0 -> 8.2.0
Date: Mon, 17 Apr 2023 20:48:20 +0000
Message-ID: <226694.c1512065291@nixpkgs.nixlore.dev>
In-Reply-To: <226694@nixpkgs.nixlore.dev>
References: <226694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226694#issuecomment-1512065291
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin build failure is of the `qt5scintilla` dependency. Seems good to me - allmost all `octavePackages` successfully built. the rest of the failures are present since octave changed their infrastructure. Pushed changes that's supposed to fix it, will merge when CI is green - minus the darwin failures which I won't fix.

@ofborg build octavePackages.ltfat octavePackages.stk
