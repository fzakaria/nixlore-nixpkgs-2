From: "thelegy" <thelegy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimc: unstable-2021-09-08 -> 0.6.14
Date: Sun, 26 Dec 2021 12:25:43 +0000
Message-ID: <150285.c1001169801@nixpkgs.nixlore.dev>
In-Reply-To: <150285@nixpkgs.nixlore.dev>
References: <150285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150285#issuecomment-1001169801
X-GitHub-Login: thelegy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it ok for us to keep the package name `multimc`? Upstream is very clear about the name being only legaly used when refering to the prebuilt binaries from multimc.org and never for any custom builds.

Maybe creating `multimc-bin` and `DevLauncher` (we could also brand the latter ourselfes to give it a better name) could coexist as a package and `multimc` could fail to evaluate with an explanation and a reference to both?

Also a nice addition could be to detect on startup, that there is no config for the variant of the launcher, but for the other one, so the config could be copied over the ease the migration.
