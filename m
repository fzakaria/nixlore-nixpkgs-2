From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rewrite raspberrypi-builder.sh based on extlinux
Date: Wed, 02 Sep 2020 05:39:05 +0000
Message-ID: <91295.c685312538@nixpkgs.nixlore.dev>
In-Reply-To: <91295@nixpkgs.nixlore.dev>
References: <91295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91295#issuecomment-685312538
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that Shellcheck is a nice to have as a part of the CI/CD process, but the amount and weight of the additional dependencies is concerning. My Rpi4 is still compiling pandoc after a day, and I'm not sure if it's stuck or not. If there would be a guaranteed binary distribution, this wouldn't be necessarily as concerning, but I'm not familiar about what level of binary distribution is supported, especially for AArch64. I have the impression that the Hydra server builds and caches stuff, but what packages are cached and for what architectures?

Also, I don't see Shellcheck as something that would need to run as a part of the build on every user's machine, but more as a CI tool that prevents oopsies. Is there any distinction with that in NixOS?
