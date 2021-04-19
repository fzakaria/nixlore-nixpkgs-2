From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudnn_cudatoolkit_11_0: 8.1.0 -> 8.1.1
Date: Mon, 19 Apr 2021 06:32:55 +0000
Message-ID: <119778.c822208472@nixpkgs.nixlore.dev>
In-Reply-To: <119778@nixpkgs.nixlore.dev>
References: <119778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119778#issuecomment-822208472
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are sure the lib directory should be 2.8 GB?

They seem to be including CuDNN now, which is great! But something seems to have gone wrong there with symbolic links. I wil have a look tonight. In the meanwhile, I'll put this into draft to avoid that it gets merged.
