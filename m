From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-04-05
Date: Sun, 09 Apr 2023 07:16:31 +0000
Message-ID: <224806.c1501060598@nixpkgs.nixlore.dev>
In-Reply-To: <224806@nixpkgs.nixlore.dev>
References: <224806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224806#issuecomment-1501060598
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Madouura: I'm afraid that most of `llvmPackages_rocm` won't build now, ~_probably_ after glibc changed something in their include files~.  (should be bisectable with lots of CPU power)  https://hydra.nixos.org/build/215014044
