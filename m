From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] voms: init at 2021-05-04, xrootd: add voms support
Date: Fri, 25 Feb 2022 16:07:40 +0000
Message-ID: <161732.c1050985798@nixpkgs.nixlore.dev>
In-Reply-To: <161732@nixpkgs.nixlore.dev>
References: <161732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161732#issuecomment-1050985798
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The LXPLUS test result for `root://` input isn't positive.
```
Error in <TNetXNGFile::Open>: [FATAL] Auth failed: Could not load authentication handler.
terminate called after throwing an instance of 'std::runtime_error'
  what():  GetBranchNames: error in opening the tree tree/treeMaker
```
