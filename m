From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatoolkit-{9,9_0,9_1,9_2}: remove
Date: Mon, 19 Apr 2021 07:30:05 +0000
Message-ID: <119783.c822241120@nixpkgs.nixlore.dev>
In-Reply-To: <119783@nixpkgs.nixlore.dev>
References: <119783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119783#issuecomment-822241120
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I also feel that there's no need to keep so many versions of cudatoolkit around.
> > Maybe we could even go further than that?
> 
> I agree that less is more. What versions do you propose to remove? I think we should keep two major versions. Some machine learning libraries are trailing a bit behind and e.g. with PyTorch 1.7.x there were issues with some convolution layers with CUDA 11.
> 
> I guess we could keep the latest point version for the last two major versions? Currently that would mean keeping only 10.2 and 11.3.

Sounds good for me. 👍
