From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init julia_16
Date: Thu, 08 Apr 2021 15:19:16 +0000
Message-ID: <118000.c815909808@nixpkgs.nixlore.dev>
In-Reply-To: <118000@nixpkgs.nixlore.dev>
References: <118000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118000#issuecomment-815909808
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue 06 Apr 2021, Samuel Ainsworth wrote:
> 
> I would not trust this PR in its current form. The numerical issues seem to be more than just a few epsilons away. I think there's some kind of issue with the way it's linking against blas/lapack/something else. I'm curious to compare with @ninjin's derivation once it's ready. 
> 
> Ultimately I think we should merge the first thing that passes the test suite and then we can clean it up and refactor from there. But right now all of the existing julia versions are rightly marked as broken. 

We should be able to satiate that curiosity shortly. I got all tests passing this morning, worked out the patches, and have almost cleaned up the expression to be ready. Apologies for being slow as I have a day job and this was far larger of an undertaking than I ever imagined, but I should be able to have it in a PR tomorrow afternoon/evening (Asia/Tokyo).
