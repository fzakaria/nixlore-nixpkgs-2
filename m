From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnn: init 8.8.0; rewrite to assist maintainability
Date: Sat, 25 Feb 2023 05:46:49 +0000
Message-ID: <217363.c1445003121@nixpkgs.nixlore.dev>
In-Reply-To: <217363@nixpkgs.nixlore.dev>
References: <217363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217363#issuecomment-1445003121
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Failed derivations

- [x] TensorRT-8.4.0.6.Linux.x86_64-gnu.cuda-11.6.cudnn8.3.tar.gz.drv (derivation hash: j5r8g41359g4jsw3cd2dg6ylkfcjyncm)
  - https://gist.github.com/686b281045957cc160cc2381981cb21c
  - Unrelated error; don't have it in my store
- [x] tensorflow-gpu-2.11.0.drv (derivation hash: cimd54qzsc0h4vyfr6jf465xsn4hc2hc)
  - https://gist.github.com/634c38995873d870eedc11d034f51fb3
  - Unrelated error, `version 'GLIBCXX_3.4.30' not found` nonsense
