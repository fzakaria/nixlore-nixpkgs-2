From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Update ROCm to 3.7.0
Date: Fri, 21 Aug 2020 16:48:23 +0000
Message-ID: <95489.c678387166@nixpkgs.nixlore.dev>
In-Reply-To: <95489@nixpkgs.nixlore.dev>
References: <95489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95489#issuecomment-678387166
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's fine, but I can't say I've ever seen the issue reported by @Flakebi, and I do not see it with my ROCm 3.5 install. The reason the derivation existed was due to AMD having some extensions relating to OpenCL. This has been a very confused situation that has caused issues with having a suitable headers for AMD's implementation, but it has never been well-documented. I can keep it i the overlay in case it is an issue.
