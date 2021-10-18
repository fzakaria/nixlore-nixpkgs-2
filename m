From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: cleanup; point dotnet-sdk alias to 5.0; remove unsupported SDKs
Date: Mon, 18 Oct 2021 21:07:55 +0000
Message-ID: <139571.r782576609@nixpkgs.nixlore.dev>
In-Reply-To: <139571@nixpkgs.nixlore.dev>
References: <139571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139571#pullrequestreview-782576609
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the contribution! I really appreciate it. Just a few minor issues:

The manual does stilllseem to mention `netcore` a few times. `nixpkgs-review` Also seems to fail on `evenstore`, is that an regression?

Result of `nixpkgs-review pr 139571` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- eventstore

  5 packages built:

- dotnet-aspnetcore
- dotnet-runtime (dotnetCorePackages.runtime_5_0)
- dotnet-sdk
- dotnetCorePackages.runtime_3_1
- wasabiwallet
