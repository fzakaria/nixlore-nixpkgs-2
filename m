From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Tue, 25 Apr 2023 13:28:39 +0000
Message-ID: <201027.c1521792341@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#issuecomment-1521792341
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kirillrdy @hacker1024 It appears that it's already cached on cache.nixos.org, building without cache fails indeed. Didn't check that.
> 
> This would need fixing. Also does this mean that the assets under a google storage url get changed without notice?

I'll run a diff soon and take a look at what changed. If this is the case, we may need to find another way to get assets in a stable manner. If there's no obvious answer we'll need to talk to Google about it.

Once the engine PR is ready this will no longer be an issue.
