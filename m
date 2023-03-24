From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.torch-bin: misleading license
Date: Fri, 24 Mar 2023 08:27:50 +0000
Message-ID: <222468.c1482427457@nixpkgs.nixlore.dev>
In-Reply-To: <222468@nixpkgs.nixlore.dev>
References: <222468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222468#issuecomment-1482427457
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Intel Open Source License is a modified version of BSD clause 3 and [OSI approved](https://spdx.org/licenses/Intel.html). The CUDA EULA has [distribution requirements](https://docs.nvidia.com/cuda/eula/index.html#distribution-requirements). I'm not sure how those requirements apply in combination with `torch` but distribution requirements make something unfree quickly in the FSF definition.
