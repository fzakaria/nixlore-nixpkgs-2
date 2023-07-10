From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: The future of SDKs on Darwin
Date: Mon, 10 Jul 2023 18:12:11 +0000
Message-ID: <242666.c1629463602@nixpkgs.nixlore.dev>
In-Reply-To: <242666@nixpkgs.nixlore.dev>
References: <242666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242666#issuecomment-1629463602
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since I agree with most of this, I don't really have much to add. I don't think we need to worry about 10.13, that work is progressing, I will be opening PRs soon.

Will that introduce a new `apple_sdk_10_13` or modify the existing `apple_sdk`? I ask to illustrate the direction I’d like to see the SDKs go, which is a separate release for each version. `apple_sdk` is then set to the default SDK for the architecture — similar to LLVM where there are multiple `llvmPackages_X` but only one `llvmPackages` that is the default for the platform.
