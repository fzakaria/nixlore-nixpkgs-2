From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: allow adding custom runner name suffix
Date: Fri, 10 Feb 2023 11:02:08 +0000
Message-ID: <210576.c1425635844@nixpkgs.nixlore.dev>
In-Reply-To: <210576@nixpkgs.nixlore.dev>
References: <210576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210576#issuecomment-1425635844
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR @kwbauson! Unfortunately, I didn't see this until now. Feel free to ping me in the future (and I'm quite sure @newAM and @aanderse would also be happy to take a look)!

It definitely makes sense to omit the `--name` argument altogether if the NixOS module option is not defined. I wonder, however, if we should just adopt `name` to accept `types.str` and remove the shell escaping. Or am I missing something?
