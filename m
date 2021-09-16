From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatoolkit_11_{3,4}: init at 11.{3,4}.1
Date: Thu, 16 Sep 2021 21:25:54 +0000
Message-ID: <136655.c921261514@nixpkgs.nixlore.dev>
In-Reply-To: <136655@nixpkgs.nixlore.dev>
References: <136655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136655#issuecomment-921261514
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did we agree to use gcc10 for cudatoolkit 11.4? Besides that LGTM. All the samples I tried out work on my machine.

I picked gcc versions according to the docs [here](https://docs.nvidia.com/cuda/archive/11.3.1/cuda-installation-guide-linux/index.html#system-requirements) and [here](https://docs.nvidia.com/cuda/cuda-installation-guide-linux/index.html#system-requirements). So according to NVIDIA they _should_ be happy combos. If we come across issues in updating the `cudatoolkit_11` alias, it should be pretty easy to detect any issues.
