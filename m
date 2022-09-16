From: "aou" <aou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Fri, 16 Sep 2022 16:55:14 +0000
Message-ID: <165188.c1249582856@nixpkgs.nixlore.dev>
In-Reply-To: <165188@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#issuecomment-1249582856
X-GitHub-Login: aou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GoogleBot42 actually I'm re-reading the original PR and maybe have misunderstood the functionality of reverse_prime -- it sounds a lot more similar than I thought to existing offload, where iGPU renders and offloads some workload to nvidia, with maybe the addition of being able to use external monitors. Something that I'm kind of able to do with offloading, but with the above mentioned limitations.
