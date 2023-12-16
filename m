From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request: fetchZip: repack option to recompress the output
Date: Sat, 16 Dec 2023 17:03:17 +0000
Message-ID: <255657.c1858872093@nixpkgs.nixlore.dev>
In-Reply-To: <255657@nixpkgs.nixlore.dev>
References: <255657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255657#issuecomment-1858872093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When `chromium`'s tarball exceeded `hydra.nixos.org`'s configured `max_output_size`[1](#user-content-fn-1-80cedb4b1ffa2a3f34d4d1ccfe4259ce), we could have easily increased that limit instead.

I think it is worth having that option. Bumping those limits probably hurts scalability. 

But we should add a good comment informing users about the drawbacks and not light hearted use it everywhere 3 days after the merge.

When optimizing the store or having a file system like zfs, it could be more efficient storage wise to have more small files.
