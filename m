From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Sat, 01 May 2021 02:08:06 +0000
Message-ID: <105026.c830489501@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-830489501
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm getting this after the latest update:
> 
> ```
> error: --- BadStorePath
> store path 'hcy062ff9xjg7bh0sak87cpp12j32zyh-' has an empty name
> ```
> 
> Seems like hydra is having the same issue.

Right now, this is expected. I'm hoping to merge very soon, so I removed the provisional bootstrap tools. I've been trying to run through the sanity test but I'm running into problems cross compiling the bootstrap tools with the new clang changes from #111487.

Unfortunately github's interface seems to hide recent discussion every time I fix a bug and push the squashed branch.
