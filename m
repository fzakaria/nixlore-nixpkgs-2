From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_15: run test suite and mark as broken
Date: Sun, 16 May 2021 07:12:30 +0000
Message-ID: <121114.c841779416@nixpkgs.nixlore.dev>
In-Reply-To: <121114@nixpkgs.nixlore.dev>
References: <121114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121114#issuecomment-841779416
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu 29 Apr 2021, ninjin wrote:
> 
> On Thu 29 Apr 2021, Samuel Ainsworth wrote:
> > 
> > Not quite yet, iiuc @ninjin will be making that happen in a forthcoming PR. 
> 
> Yes, needs some mild polishing: regular expressions into patches and removal of cusses.

All right, binary packages for v1.0.5 and v1.6.1 are now in a PR [1].

[1]: https://github.com/NixOS/nixpkgs/pull/123188

The 21.05 feature freeze is now five days away [2], so I guess we need a decision here. Personally, barring a working v1.6.x expression that builds from source (which I deem highly unlikely any time soon) I do think it makes sense to keep `julia_15` around. But, with tests disabled as it otherwise will not build and marked as broken so that the user can explicitly enable it if desired. Thoughts?

[2]: https://github.com/NixOS/nixpkgs/issues/121972
