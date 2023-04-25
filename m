From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Tue, 25 Apr 2023 00:59:00 +0000
Message-ID: <224927.c1521014924@nixpkgs.nixlore.dev>
In-Reply-To: <224927@nixpkgs.nixlore.dev>
References: <224927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224927#issuecomment-1521014924
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The key is to not break anything that is currently broken on master. once we can get to that point we're set to merge. taking a cursory glance at the list, the most concerning entries to me appear to be `cuda-samples`, jaxlib, and `tensorflow-gpu`. it's worth noting that in some cases we can afford to pin some packages to prior versions of CUDA, however this comes at a cost in terms of disk space and is preferably avoided for popular packages, like JAX and TF.
