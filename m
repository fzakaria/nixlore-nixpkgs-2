From: "Detegr" <Detegr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-functions-core-tools: patch /bin/bash
Date: Fri, 29 Sep 2023 20:35:37 +0000
Message-ID: <258081.c1741460003@nixpkgs.nixlore.dev>
In-Reply-To: <258081@nixpkgs.nixlore.dev>
References: <258081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258081#issuecomment-1741460003
X-GitHub-Login: Detegr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems really hacky.

100% agreed :D

> I'd prefer switching to building from source, which should be hard to do using `buildDotnetModule`

I was having difficulty building it with normal dotnet toolchain. I'll give `buildDotnetModule` a shot tomorrow, maybe it has sane defaults that will just work.
