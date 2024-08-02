From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Google-Chrome: Add macOS versions
Date: Fri, 02 Aug 2024 16:33:16 +0000
Message-ID: <162436.c2265758222@nixpkgs.nixlore.dev>
In-Reply-To: <162436@nixpkgs.nixlore.dev>
References: <162436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162436#issuecomment-2265758222
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor There are a two issues. The first one, which is a blocker, is that the `.dmg` file that Chrome uses is in the `ULMO` format, which currently cannot be handled by `undmg` or `_7zz`. Although, if https://github.com/matthewbauer/undmg/pull/11 gets merged, I will update `undmg`, and that won't be an issue. If the PR continues to be stale, I will make a PR adding https://github.com/matthewbauer/undmg/pull/11 as a patch, which will solve this issue (I tested out the patch on my local Nixpkgs, and it works. Hopefully, it will get merged soon)

The other issue that is slightly less bad is it seems like there isn't a versioned URL for darwin I was looking all around the Google Chrome site but couldn't find anything sadly, if you can help with this part that would be nice, otherwise we can use https://web.archive.org/ URL
