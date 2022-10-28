From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-10-28
Date: Fri, 28 Oct 2022 09:08:17 +0000
Message-ID: <198236.c1294736756@nixpkgs.nixlore.dev>
In-Reply-To: <198236@nixpkgs.nixlore.dev>
References: <198236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198236#issuecomment-1294736756
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, let's start linux-only rebuilds now, trying to fix any larger regressions and then on November 1 we can add the critical openssl security fix and merge soon-ish aftewards.

_`*-darwin` builds most likely won't be finished when merging this to master, as openssl rebuilds stdenv for them and they rebuild much slower on Hydra than `*-linux` anyway._
