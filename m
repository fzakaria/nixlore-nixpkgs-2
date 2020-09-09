From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.09
Date: Wed, 09 Sep 2020 12:32:33 +0000
Message-ID: <97479.c689532231@nixpkgs.nixlore.dev>
In-Reply-To: <97479@nixpkgs.nixlore.dev>
References: <97479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97479#issuecomment-689532231
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uri-canva that is possible by opening an evaluation of `nixpkgs/nixpkgs-20.09-darwin` and the you have to hit the **Compare to** button and select `nixpkgs/staging-20.09`. All "Newly failing" builds are fine one `staging-20.09`, but fail on `nixpkgs-20.09-darwin`.

However it should be sufficient to filter for jobs matching `x86_64-darwin` in `Search jobs by name`, right?
