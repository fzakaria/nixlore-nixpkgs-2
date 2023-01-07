From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk_6.0: 6.0.403 -> 6.0.405
Date: Sat, 07 Jan 2023 06:23:29 +0000
Message-ID: <206767.c1374390947@nixpkgs.nixlore.dev>
In-Reply-To: <206767@nixpkgs.nixlore.dev>
References: <206767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206767#issuecomment-1374390947
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`roslyn` built until #206765 was merged and the specific versions of .NET Core 3.1 that it depended on (should this package specify `dotnet-runtime`?).

`msbuild` depends on `roslyn`.
