From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.jaxlib: NVIDIA GPU not detected correctly
Date: Tue, 25 Jan 2022 21:29:07 +0000
Message-ID: <156767.c1021626138@nixpkgs.nixlore.dev>
In-Reply-To: <156767@nixpkgs.nixlore.dev>
References: <156767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156767#issuecomment-1021626138
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does tensorflow/pytorch default `cudaSupport = true` or do they also default to not including it? These days everyone is training on GPUs, so maybe another solution here is to just default to `cudaSupport = true`.

The overlay solution would work but it requires massive rebuilds of the entire ecosystem to be done by every user.
