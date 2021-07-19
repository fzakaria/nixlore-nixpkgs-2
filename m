From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_16-bin: 1.6.1 -> 1.6.2
Date: Mon, 19 Jul 2021 08:44:13 +0000
Message-ID: <130458.c882364571@nixpkgs.nixlore.dev>
In-Reply-To: <130458@nixpkgs.nixlore.dev>
References: <130458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130458#issuecomment-882364571
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat 17 Jul 2021, Michael Raskin wrote:
> 
> Arguably some of the fixes are silent data corruption issues in corner cases, and in the context of a programming language it is hard to specify further specific impact or security implications.

I would tend to agree @7c6f434c. Mostly though I am just looking to establish how we do this from now on for Julia so that I can set things on “auto pilot” going forward. I suspect @SuperSandro2000 you have a good overview what other programming language packages do, what do you think of our line of reasoning here in favour for a possible backport? Alternatively, who could we ping for an opinion?

A minor side note, with v1.7.0 on the horizon I suppose a similar discussion may arise as v1.6.x will be considered unmaintained once it is released. To make matters worse, v1.7.0 will likely include breaking changes for our users that are on v1.6.x. I suppose we could allow bumping `julia-stable-bin` to `julia_17-bin`, but keep `julia_16-bin` around (perhaps marking it as insecure?).
