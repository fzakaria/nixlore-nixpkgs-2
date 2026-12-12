From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcovr: 8.4 -> 8.9
Date: Sat, 12 Dec 2026 19:11:30 +0000
Message-ID: <485804.c7658081961@nixpkgs.nixlore.dev>
In-Reply-To: <485804@nixpkgs.nixlore.dev>
References: <485804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485804#issuecomment-7658081961
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After month of stale, i decided to put an agent on this pr to investigate what where the sources of problems in the test suite that was blocking. It turns out that most errors came from `hardeningDisable = [ "fortify" ];`, which i would never have thought about.
