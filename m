From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Wed, 05 Apr 2023 02:26:35 +0000
Message-ID: <223664.c1496833080@nixpkgs.nixlore.dev>
In-Reply-To: <223664@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#issuecomment-1496833080
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @samuela Thank you a lot for reviewing this! I decided that the load_libstdcxx test needed much more work, so I moved it into a separate PR https://github.com/NixOS/nixpkgs/pull/224686. Let's focus here on making ML stuff in our master branch work with CUDA asap. We can test things manually for now

Good idea! I think that makes thing much simpler, which is always a good thing

I guess my only remaining question (https://github.com/NixOS/nixpkgs/pull/223664#discussion_r1157942052) is why don't we remove `backendStdenv` entirely now? seems like it's a footgun that is no longer needed after this pr?
