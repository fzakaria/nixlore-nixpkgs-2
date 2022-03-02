From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "buildDotnetModule: enable RestoreUseStaticGraphEvaluation"
Date: Wed, 02 Mar 2022 15:19:11 +0000
Message-ID: <162476.c1057048607@nixpkgs.nixlore.dev>
In-Reply-To: <162476@nixpkgs.nixlore.dev>
References: <162476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162476#issuecomment-1057048607
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this has gotten fixed with https://github.com/dotnet/msbuild/pull/7361, in my opinion we should re-enable the flag once we confirm it fixes these problems and the pull hits a tagged release. In the meantime I'll merge this, thanks for the fix!

It's also planned to enable the flag by default, see https://github.com/NuGet/Home/issues/9803. Progress on that looks a bit stale, but seeing how there aren't any open issues left I imagine we won't find more regressions from it.
