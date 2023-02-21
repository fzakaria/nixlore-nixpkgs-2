From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmm: use gfortran11 and gcc11Stdenv
Date: Tue, 21 Feb 2023 13:23:48 +0000
Message-ID: <217481.c1438485839@nixpkgs.nixlore.dev>
In-Reply-To: <217481@nixpkgs.nixlore.dev>
References: <217481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217481#issuecomment-1438485839
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It fails to build on `aarch64-linux`

I see. I think for aarch64 the stdenv = gcc9Stdenv. I can add this but it becomes more an more granular :grimacing:
