From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use conditionals for all architecture dependent initrd modules
Date: Wed, 13 Jan 2021 15:04:13 +0000
Message-ID: <109280.c759507070@nixpkgs.nixlore.dev>
In-Reply-To: <109280@nixpkgs.nixlore.dev>
References: <109280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109280#issuecomment-759507070
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we add a NixOS option for allowMissing that defaults to false?
> Reasoning for this idea: We can fix regressions on Hydra and users could contribute fixes for other architectures but we cannot consider all custom kernel configurations (and minimal kernel configs will miss a lot of modules!)

We should consider this as a temporary stop gap measure, but what we really want to do here is make the module system less opinionated on the list of default modules.
