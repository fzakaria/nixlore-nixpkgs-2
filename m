From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-plugins-bad cannot use nvcodec by default
Date: Thu, 01 Sep 2022 19:02:27 +0000
Message-ID: <189217.c1234668324@nixpkgs.nixlore.dev>
In-Reply-To: <189217@nixpkgs.nixlore.dev>
References: <189217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189217#issuecomment-1234668324
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mmm, I see. What is your take on the current pattern of adding a build argument like enableCuda which defaults to false but allows users to override? For ML packages, we have a pattern of keeping both eg jaxlib and jaxlibWithCuda so that end users can choose between the smaller, non-CUDA version and the larger, unfree, CUDA-enabled version.

I think if cuda availability is critical for a use case, then having a cuda variant makes sense. But for gstreamer plugins, it's not critical, but a big QoL win if nvidia is available.
