From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet ecosystem: various fixes
Date: Sat, 30 Apr 2022 17:52:33 +0000
Message-ID: <170300.c1114027597@nixpkgs.nixlore.dev>
In-Reply-To: <170300@nixpkgs.nixlore.dev>
References: <170300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170300#issuecomment-1114027597
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have cherry-picked the `nuget-to-nix` commit from #170300 as well, with the idea that I'll work on lockfile generation and the passthru update script next. I figured it'd be best to try to get those changes in before #170300 so that it can stabalise and we don't needlessly invalidate any hashes.

Is there anything blocking this PR? Would love to see it get merged, I am fairly certain none of this should be breaking :blush:
