From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocm-opencl-runtime: "Output limit exceeded" on Hydra
Date: Sun, 04 Dec 2022 09:34:54 +0000
Message-ID: <203949.c1336360107@nixpkgs.nixlore.dev>
In-Reply-To: <203949@nixpkgs.nixlore.dev>
References: <203949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203949#issuecomment-1336360107
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra's limit is 2 GiB for the sum of build output sizes (non-transitive) of a single build.
