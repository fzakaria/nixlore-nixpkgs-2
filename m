From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error: ipfs repo needs migration
Date: Fri, 26 Feb 2021 12:15:28 +0000
Message-ID: <113343.c786612207@nixpkgs.nixlore.dev>
In-Reply-To: <113343@nixpkgs.nixlore.dev>
References: <113343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113343#issuecomment-786612207
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should run the migrations automatically. It isn't great to have your system stop working.

They don't really *recommend* backups, they say to do them if you want to be extra safe. I think we should just rely on the user having their own backups anyways. https://github.com/ipfs/fs-repo-migrations/blob/master/run.md#step-0-back-up-your-repo-optional

We should probably have a flag to control this, but I think default-enabled would be fine.
