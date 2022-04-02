From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fix `pytorchWithCuda`, fix `cupy`, upgrade `cudnn`
Date: Sat, 02 Apr 2022 15:41:28 +0000
Message-ID: <166784.c1086664501@nixpkgs.nixlore.dev>
In-Reply-To: <166784@nixpkgs.nixlore.dev>
References: <166784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166784#issuecomment-1086664501
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build succeeds with CUDA 11.3: https://hercules-ci.com/github/SomeoneSerge/nixpkgs-unfree/jobs/139
Torchvision succeeds in the overlay where cuda11 is used globally
