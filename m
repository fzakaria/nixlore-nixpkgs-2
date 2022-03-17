From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnetCorePackages.*_6_0: 6.0.0 -> 6.0.3
Date: Thu, 17 Mar 2022 20:55:21 +0000
Message-ID: <164276.c1071459932@nixpkgs.nixlore.dev>
In-Reply-To: <164276@nixpkgs.nixlore.dev>
References: <164276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164276#issuecomment-1071459932
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess these failing packages didn't get picked up by nixpkgs-review because they're not compatible with my darwin machine?

I guess so, that's pretty annoying.

> Is there any way to know of packages that wont get built with nixpkgs-review but depend on the changes you've made?

I'm not entirely sure. I have been meaning to write a script to automatically regenerate the lockfiles (at least for `buildDotnetModule` derivations), which would need that as well. Maybe @SuperSandro2000 or @Mic92 know?

In the meantime I've updated the lockfiles at [this branch](https://github.com/IvarWithoutBones/nixpkgs/commits/dotnet-sdk-update-locks), feel free to cherry-pick those commits. I've also fixed the order there, the `*: update dependencies` commits were made before the actual update of the sdk.
