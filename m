From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle: Add 7-rc-2, leave latest pointing at 6.8
Date: Tue, 06 Apr 2021 08:10:52 +0000
Message-ID: <117462.c813922477@nixpkgs.nixlore.dev>
In-Reply-To: <117462@nixpkgs.nixlore.dev>
References: <117462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117462#issuecomment-813922477
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems like a good idea to test the compatibility of the new version. I am not quite sure what breaking changes 7.0 will introduce so we should definitely have an eye on this before we change the default version.

Yeah, I didn't spell it out, but my idea is to enable people testing as early as possible. With the RC, Gradle developers are asking for feedback, and Nix/NixOS users could contribute to/influence the release (also regarding interop with Nix/NixOS, something I am trying, not very successfully, at https://github.com/gradle/gradle/issues/16645).

I guess by "the default version" you mean `nixpkgs.gradle`? Could you point me to its definition please? I'd think that `gradle_latest` should always point at the most recent release (i.e. it should point to `gradle_7` as soon as it is out), but `nixpkgs.gradle` and `nixpkgs.gradle_latest` could resolve to different versions for some transition period.

Are there any guidelines on `nixpkgs.*_latest`?
