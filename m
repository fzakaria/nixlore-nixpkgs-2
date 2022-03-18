From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnetCorePackages.*_6_0: 6.0.0 -> 6.0.3
Date: Fri, 18 Mar 2022 12:40:27 +0000
Message-ID: <164276.r914308076@nixpkgs.nixlore.dev>
In-Reply-To: <164276@nixpkgs.nixlore.dev>
References: <164276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164276#pullrequestreview-914308076
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the work, I especially like what you've done with the `print-hashes` script :blush:

Tested basic functionality with a few packages, all seems to work as expected. This looks good to me :+1:

Result of `nixpkgs-review pr 164276` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.writers

  14 packages built:

- ArchiSteamFarm
- btcpayserver
- discordchatexporter-cli
- dotnet-aspnetcore (dotnetCorePackages.aspnetcore_6_0)
- dotnet-runtime (dotnetCorePackages.runtime_6_0)
- dotnet-sdk (dotnet-sdk_6 ,dotnetCorePackages.sdk_6_0)
- github-runner
- inklecate
- jackett
- nbxplorer
- omnisharp-roslyn
- opentabletdriver
- pinta
- ryujinx

Reviewed-by: IvarWithoutBones <IvarWithoutBones@users.noreply.github.com>
