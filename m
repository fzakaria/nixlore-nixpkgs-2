From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Thu, 09 Nov 2023 23:34:59 +0000
Message-ID: <256230.r1723687183@nixpkgs.nixlore.dev>
In-Reply-To: <256230@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#pullrequestreview-1723687183
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"cuda" is an overloaded term in the sense that NVIDIA uses it to describe a user-land set of libraries but also distributes the ["NVIDIA driver"](https://www.nvidia.com/download/index.aspx) as part of CUDA Toolkit. 

IIUC this diff introduces the option to expose general GPU driver paths, eg `/run/opengl-driver/lib`, when running Nix tests. In that case is it appropriate to name the option "cuda"? For example, how would users enable GPU tests on AMD GPUs? Would that also be with the "cuda" option?
