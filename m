From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.generators.toINI cannot generate files without "sections"
Date: Thu, 29 Feb 2024 00:22:56 +0000
Message-ID: <107491.c1970156617@nixpkgs.nixlore.dev>
In-Reply-To: <107491@nixpkgs.nixlore.dev>
References: <107491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107491#issuecomment-1970156617
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @benaryorg and @tim-tx this is finally fully implemented with `pkgs.formats.iniWithGlobalSection` from https://github.com/NixOS/nixpkgs/pull/286399!
