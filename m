From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.sdk_5_0: 5.0.200 -> 5.0.202 and fix build failure of `osu-lazer` and `ryujinx`
Date: Thu, 15 Apr 2021 16:56:50 +0000
Message-ID: <119456.c820583284@nixpkgs.nixlore.dev>
In-Reply-To: <119456@nixpkgs.nixlore.dev>
References: <119456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119456#issuecomment-820583284
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, thanks for fixing the builds and bumping these packages!

> I reverted changes of update script now, but they would not able to work until maintainers update their global nixpkgs to have this PR included (normally, until this PR gets into nixos-unstable).

I don't think there's anything wrong with this, if anyone would like to use the updater scripts in the meantime they can always locally make those changes.

I don't think it makes sense to modify the script permanently just  for the few days it takes to hit nixpkgs-unstable, especially since you've already updated the packages with this PR. It most likely won't be used for the coming few days anyway.
