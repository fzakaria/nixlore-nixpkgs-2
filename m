From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi-bin: 3.1.0 -> 3.3.0
Date: Mon, 24 May 2021 14:43:43 +0000
Message-ID: <123900.c847090167@nixpkgs.nixlore.dev>
In-Reply-To: <123900@nixpkgs.nixlore.dev>
References: <123900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123900#issuecomment-847090167
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@t0yv0 Hmm, this is what I get on both my NixOS x86_64 machine and my Ubuntu x86_64 machine:

```
$ nix-prefetch-url https://get.pulumi.com/releases/sdk/pulumi-v3.3.0-linux-x64.tar.gz
[59.9 MiB DL]
path is '/nix/store/lgcklqyad6nwbk43fczkb6syjymdrksv-pulumi-v3.3.0-linux-x64.tar.gz'
1n3gyhrnmg9rl0hif83cw6cmfl733rw83ghpy1m5vz42h5qcxb2q
```

but the declared hash in both PRs is `0kcq7zwgbp465lx7p80l5xc50xdmydq32djzis0973hxlkgliiq6` ...

Plus the build has passed in https://github.com/NixOS/nixpkgs/pull/123625 , so not sure what's going on here... 
Maybe I'm getting a slightly different binary due to some CDN caching, since you mention it has happened before?
Can you or anyone else try that nix-prefetch-url ?
