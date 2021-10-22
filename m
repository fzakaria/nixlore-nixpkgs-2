From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "linux_testing_bcachefs: upstream tarballs rather patchsets"
Date: Fri, 22 Oct 2021 14:40:24 +0000
Message-ID: <142399.c949694364@nixpkgs.nixlore.dev>
In-Reply-To: <142399@nixpkgs.nixlore.dev>
References: <142399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142399#issuecomment-949694364
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Maintaining a kernel requires more commitment than an average package.

this is a testing kernel, so it has lower priority for me than a reqular package

i argued before that a patch makes no sense https://github.com/NixOS/nixpkgs/issues/121767#issuecomment-833002911

>this would break it in unexpected way [...] it would break the main use case of the package (testing what upstream provides and report issues)

this is exactly what happened, so i don't understand why this is again a patch

no one should use this kernel for anything other than testing this kernel. that should be clear, but we might have to add a warning

in my opinion, the kernel should be exactly what upstream provides, with some delay. when users want the latest commit, they can override the package

i guess it's this https://nixos.wiki/wiki/Linux_kernel#Pinning_a_kernel_version

i'm waiting for months for a reply to my reported issues from upstream, so i don't have a lot of motivation to update the package...
