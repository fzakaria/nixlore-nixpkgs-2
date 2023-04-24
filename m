From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] faiss: 1.7.2 -> 1.7.4
Date: Mon, 24 Apr 2023 10:59:08 +0000
Message-ID: <224083.c1519908675@nixpkgs.nixlore.dev>
In-Reply-To: <224083@nixpkgs.nixlore.dev>
References: <224083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224083#issuecomment-1519908675
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 224083 --extra-nixpkgs-config '{ cudaCapabilities = [ "8.6" ]; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built:

- faiss (python310Packages.faiss)
- faiss.demos (python310Packages.faiss.demos)
- faissWithCuda
- faissWithCuda.demos
- python310Packages.autofaiss
- python310Packages.autofaiss.dist
- python310Packages.pytorch-metric-learning
- python310Packages.pytorch-metric-learning.dist
- python311Packages.autofaiss
- python311Packages.autofaiss.dist
- python311Packages.faiss
- python311Packages.faiss.demos
