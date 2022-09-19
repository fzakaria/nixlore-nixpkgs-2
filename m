From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildBazelPackage: fix sandboxed builds on darwin
Date: Mon, 19 Sep 2022 01:25:21 +0000
Message-ID: <147649.c1250448238@nixpkgs.nixlore.dev>
In-Reply-To: <147649@nixpkgs.nixlore.dev>
References: <147649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147649#issuecomment-1250448238
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can't run a build on darwin with sandbox enabled. Try building tensorflow (broken on master, but can try on stable) with `--sandbox`.
