From: "joachimschmidt557" <joachimschmidt557@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-gpu-tools: 1.25 -> 1.26
Date: Fri, 27 Aug 2021 17:01:20 +0000
Message-ID: <135931.c907343706@nixpkgs.nixlore.dev>
In-Reply-To: <135931@nixpkgs.nixlore.dev>
References: <135931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135931#issuecomment-907343706
X-GitHub-Login: joachimschmidt557
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon testing a bit further, most of the binaries in `/result/bin` crash with a segmentation fault, while some (e.g. `intel_gpu_top` are working). Not sure what causes this. I'll mark this as a draft until that is resolved.
