From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Thu, 23 Mar 2023 17:04:11 +0000
Message-ID: <222273.c1481558938@nixpkgs.nixlore.dev>
In-Reply-To: <222273@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#issuecomment-1481558938
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just took a first pass at going through the build failures. Remaining failures:
- [ ] tiny-cuda-nn: IIUC this is building on master. appears to be a setup.py error, but we should inspect just to be safe
- [ ] torchinfo: not sure, but these failures could plausibly be pytorch related
- [ ] ocamlPackages.torch: appears that the build timed out
- [ ] timm: not sure, but possibly pytorch related
- [ ] pymanopt: no clear error in the logs afaict
