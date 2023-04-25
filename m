From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Tue, 25 Apr 2023 00:30:13 +0000
Message-ID: <224927.c1520993115@nixpkgs.nixlore.dev>
In-Reply-To: <224927@nixpkgs.nixlore.dev>
References: <224927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224927#issuecomment-1520993115
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @GaetanLepage. Let me know if it's worth rebasing this on the master. My personal machine can't handle the nixpkgs-review for this one.

The list of breaking packages appears more manageable. Would it be enough to merge and @ the maintainers of what we suspect will break?

A few observations based on these failure logs:
- Magma probably has a quick fix: #220357, #220402
- Nvidia-thrust built for me. I think the error here is just an OOM
- Several of the python packages fail for what appear to be unrelated errors (e.g. theano and flax)

When will we be comfortable enough to request a merge?

@SomeoneSerge, @samuela
