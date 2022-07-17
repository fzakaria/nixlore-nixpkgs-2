From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: don't `doInstallCheck` on darwin by default
Date: Sun, 17 Jul 2022 10:28:44 +0000
Message-ID: <181744.c1186472927@nixpkgs.nixlore.dev>
In-Reply-To: <181744@nixpkgs.nixlore.dev>
References: <181744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181744#issuecomment-1186472927
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole thing is slow. And when I'm talking slow, I mean, I can lose a workday to them. And this is something that makes me want to stop reviewing staging on darwin.

We've previously moved the `curl` tests (back) to a passthru test in a similar fashion because they took 15 minutes (!) which was deemed too long for bootstrap packages.
