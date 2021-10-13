From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reduce size of cudnn closure incurred by `propagatedBuildInputs`?
Date: Wed, 13 Oct 2021 13:58:29 +0000
Message-ID: <141496.c942335717@nixpkgs.nixlore.dev>
In-Reply-To: <141496@nixpkgs.nixlore.dev>
References: <141496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141496#issuecomment-942335717
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now realized that the `cudatoolkit.lib` output only contains `libcudart`. This will break anything that depends on any of the other cuda libraries such as `cuFFT`. Closing.
