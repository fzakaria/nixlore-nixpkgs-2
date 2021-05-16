From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Sun, 16 May 2021 19:27:47 +0000
Message-ID: <105026.c841865234@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-841865234
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current staging-next jobset on Hydra does build the `stdenvBootstrapTools.*` jobs, and that's how I assumed you [planned](https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-841843036) to get the first step.  After the tarball upload I assumed we'll make `aarch64-darwin` just another platform... so it will automatically appear in all the non-NixOS jobsets.
