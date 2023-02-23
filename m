From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaFlags: rewrite to capture all architectures and fix NixOS#215436
Date: Thu, 23 Feb 2023 03:46:19 +0000
Message-ID: <217367.c1441182567@nixpkgs.nixlore.dev>
In-Reply-To: <217367@nixpkgs.nixlore.dev>
References: <217367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217367#issuecomment-1441182567
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unrelated but irritating — @ConnorBaker reminder to fix `torchvision` so it uses `cudatoolkit.cc` instead of whatever `stdenv` has. Ran into that problem while packaging something.
