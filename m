From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 6.1.1 -> 6.2.0
Date: Sun, 01 May 2022 09:34:47 +0000
Message-ID: <170923.c1114184491@nixpkgs.nixlore.dev>
In-Reply-To: <170923@nixpkgs.nixlore.dev>
References: <170923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170923#issuecomment-1114184491
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QEMU 6.2.0 is a major release, with [breaking changes](https://qemu-project.gitlab.io/qemu/about/removed-features.html).  It therefore does not meet the [Criteria for Backporting](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes), so we can't upgrade it on NixOS 21.11.  If there's a specific patch you want backported, we might be able to do that.  Alternatively, in Nixpkgs unstable we have the latest version of QEMU, 7.0.0.
