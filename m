From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build Pytorch
Date: Sun, 07 Jun 2020 00:33:29 +0000
Message-ID: <89403.c640137157@nixpkgs.nixlore.dev>
In-Reply-To: <89403@nixpkgs.nixlore.dev>
References: <89403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89403#issuecomment-640137157
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if this is the sort of issue I was seeing during my many `nixpkgs-review` runs for #77714 
Attaching the error I encountered just in case.
[python37Packages.pytorchWithCuda.log](https://github.com/NixOS/nixpkgs/files/4741224/python37Packages.pytorchWithCuda.log)

There were also some failures in a `nixpkgs-review` [log](https://gist.github.com/jonringer/f4acde3d40383d5c6633bb1cc2299ec6#file-pr-77714-nixpkgs-review-output-L682) that @jonringer posted, but I wasn't sure what to make of them, or if they were more builds that were failing when attempting builds with 128 cores as mentioned [here](https://github.com/NixOS/nixpkgs/pull/77714#issuecomment-639842009).
