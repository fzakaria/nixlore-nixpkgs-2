From: "sleirsgoevy" <sleirsgoevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang cannot find system headers when run in "-cc1" mode
Date: Thu, 09 Dec 2021 07:50:31 +0000
Message-ID: <148627.c989597416@nixpkgs.nixlore.dev>
In-Reply-To: <148627@nixpkgs.nixlore.dev>
References: <148627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148627#issuecomment-989597416
X-GitHub-Login: sleirsgoevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not quite the same. The project I'm trying to build essentially does a nostdinc build with its own headers, however it expects clang's internal headers (*mmintrin.h are ones of them) to be there. Missing intrinsic headers are a bug, as that does not align well with behaviour on other systems.
