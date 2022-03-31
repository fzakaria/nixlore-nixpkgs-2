From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] graalvmXX-ce: new update script & init on aarch64-darwin
Date: Thu, 31 Mar 2022 21:43:08 +0000
Message-ID: <166537.c1085152169@nixpkgs.nixlore.dev>
In-Reply-To: <166537@nixpkgs.nixlore.dev>
References: <166537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166537#issuecomment-1085152169
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another thing: `buildGraalvmNativeImage` defaults to `graalvm11-ce`, and AFAIK no packages overrides it. This mean this PR is not sufficient to build GraalVM programs on `aarch64-linux`.
> 
> We can probably override this default just to `aarch64-linux` for now, of upstream doesn't plan to release a version of GraalVM 11 for aarch64.

With https://github.com/NixOS/nixpkgs/pull/166718/ we can now set `graalvm17-ce-dev` as the default GraalVM only for one platform. This will allow us to build packages like `babashka` on `aarch64-linux`.
