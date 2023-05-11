From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap: frontend: replace vendor download with wasm build from source
Date: Thu, 11 May 2023 15:24:42 +0000
Message-ID: <231272.r1422849588@nixpkgs.nixlore.dev>
In-Reply-To: <231272@nixpkgs.nixlore.dev>
References: <231272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231272#pullrequestreview-1422849588
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Awesome :)

Just a few nits.

Oh and regarding
> one potential issue with fonts:

The frontend fetches those assets from different CDNs anyway[^1].
Not sure why there are in the release output ¯\\\_(ツ)_/¯

Comes from here:
https://github.com/lldap/lldap/blob/ab2da7b975f48f07782a5c2109183a7f84c0d6e1/Dockerfile#L86-L87

But from what I can tell, there isn't any code that actually serves them.

Could change in the future, I suppose we just keep an eye on that :)

[^1]: https://github.com/lldap/lldap/blob/ab2da7b975f48f07782a5c2109183a7f84c0d6e1/app/index.html#L8-L36
