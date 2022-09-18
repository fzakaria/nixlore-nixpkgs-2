From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bpftools: decouple version from linux_latest
Date: Sun, 18 Sep 2022 06:34:59 +0000
Message-ID: <191746.c1250203305@nixpkgs.nixlore.dev>
In-Reply-To: <191746@nixpkgs.nixlore.dev>
References: <191746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191746#issuecomment-1250203305
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there's real desire, we could add a _separate_ `bpftools_latest`, but I'd expect that occasional bump (merged into `staging` branch) will suffice.

Current rebuild impact of the package:
```
Estimating rebuild amount by counting changed Hydra jobs (parallel=unset).
  16354 x86_64-linux
```
(and somewhat lower for aarch64, most likely)
