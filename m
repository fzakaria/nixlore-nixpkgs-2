From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlibWithCuda: init at 0.1.75
Date: Thu, 27 Jan 2022 22:54:24 +0000
Message-ID: <157055.r865525562@nixpkgs.nixlore.dev>
In-Reply-To: <157055@nixpkgs.nixlore.dev>
References: <157055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157055#pullrequestreview-865525562
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LG although you might consider adding `jaxlibWithoutCuda` that has an explicit `cudaSupport = false` setting, similar to how it's done for TF and PyTorch?

This shouldn't matter for the default configuration but if anyone overrides `jaxlib` to enable CUDA support there - having an explicit alias without CUDA might be useful?

Reviewed-by: ndl <ndl@users.noreply.github.com>
