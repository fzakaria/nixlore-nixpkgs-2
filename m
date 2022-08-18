From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nuget-to-nix: small fixes, ryujinx: 1.1.213 -> 1.1.223
Date: Thu, 18 Aug 2022 20:29:56 +0000
Message-ID: <187150.c1219929411@nixpkgs.nixlore.dev>
In-Reply-To: <187150@nixpkgs.nixlore.dev>
References: <187150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187150#issuecomment-1219929411
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternatively, should we have a SDK-specific `nuget-to-nix`, like `dotnetCorePackages.sdk_6_0.passthru.nuget-to-nix` that automatically applies the correct exclusion list?

Since `nuget-to-nix` is just meant to generate lockfiles for `buildDotnetModule`, I dont really see the usecase for that. With `buildDotnetModule` it should be based off of the SDK used by the derivation already.

Im opposed to adding it, I just dont understand why you would need it
