From: "blargg" <blargg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updated discord Packages (stable)
Date: Mon, 16 Jan 2023 01:09:27 +0000
Message-ID: <210999.c1383320251@nixpkgs.nixlore.dev>
In-Reply-To: <210999@nixpkgs.nixlore.dev>
References: <210999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210999#issuecomment-1383320251
X-GitHub-Login: blargg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the main part of this PR is good. I verified that it builds and runs on x86_64-linux. I ran `nixpkgs-review` and it good. It doesn't look like there are any tests, so we should be good there.

Can you please change the commit message to match the guide in contributing? In this case, I think "discord-canary: 0.0.145 ->  0.0.146" would work.

In your current PR title, you mention "(stable)", but it doesn't look like you made any changes to the stable version of discord, is this correct? I just want to check that some part of the commit is not missing.
