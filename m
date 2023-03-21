From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Tue, 21 Mar 2023 14:18:06 +0000
Message-ID: <221652.c1477921754@nixpkgs.nixlore.dev>
In-Reply-To: <221652@nixpkgs.nixlore.dev>
References: <221652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221652#issuecomment-1477921754
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of curiosity, I would like to consult a few questions. It seems that `torch.compile` in Pytorch 2.0 requires `triton`. Currently `triton` is not in Nixpkgs yet. 

1. Does `torch.compile` work with this PR?
2. If so, how does it achieve that? My guess is that the wheel binary will have compiled `triton` shared libraries in it, but what about the `triton` python package that wraps it?

Thanks a lot!
