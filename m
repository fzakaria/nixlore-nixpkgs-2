From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nccl: refactor to fix #220340 and #221895
Date: Fri, 24 Mar 2023 02:27:56 +0000
Message-ID: <217619.c1482164264@nixpkgs.nixlore.dev>
In-Reply-To: <217619@nixpkgs.nixlore.dev>
References: <217619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217619#issuecomment-1482164264
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not familiar with what the runtime dependencies of nccl are, but these changes look reasonable to me. Perhaps @mdaiter or @orivej could comment?

nccl does not have any runtime dependencies.

The changes look good to me (although I'm not familiar with the concept of backendStdenv and don't understand why build dependencies have to be moved to nativeBuildInputs).
