From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gamescope: 3.11.49 -> 3.11.52-beta6
Date: Mon, 13 Mar 2023 14:54:16 +0000
Message-ID: <219548.c1466301283@nixpkgs.nixlore.dev>
In-Reply-To: <219548@nixpkgs.nixlore.dev>
References: <219548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219548#issuecomment-1466301283
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Scrumplex note that I have a few of the same in #215343 if you need something, kindly let me know.

:+1: 


> UPDATE: Also, Joshua said he does not want us to put vkroots as global package, since he'll never add a stable API to it, he believes it's better for every package to target a specific commit in the repo. But like you I did it anyway.

I just added vkroots inline in gamescope to address this. Especially as it's a header-only library it shouldn't really matter too much.

> UPDATE2: Put us both as co-maintainers of everything here 

done :D

> UPDATE3: Since you're adding the patches manually to a release tag, I could totally rebase my POC in this branch and stop bumping gamescope to untagged refs.

sure :D
