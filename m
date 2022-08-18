From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: init 7.0
Date: Thu, 18 Aug 2022 12:53:28 +0000
Message-ID: <187133.c1219457001@nixpkgs.nixlore.dev>
In-Reply-To: <187133@nixpkgs.nixlore.dev>
References: <187133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187133#issuecomment-1219457001
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I've found a new SDK package which is the `runtime.*.Microsoft.DotNet.ILCompiler` package, however, a simple `fetchNuget` is not enough for it, as it requires `patchelf` to work properly.

It is also not fetched on restore time, only publish time.

How should we proceed in this case @IvarWithoutBones?
