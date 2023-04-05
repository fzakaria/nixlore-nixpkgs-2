From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] singularity-tools: refactor and add definition-based image buider
Date: Wed, 05 Apr 2023 22:18:00 +0000
Message-ID: <224636.c1498230812@nixpkgs.nixlore.dev>
In-Reply-To: <224636@nixpkgs.nixlore.dev>
References: <224636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224636#issuecomment-1498230812
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed that the layout of an Apptainer/Singularity "sandbox" is very similar to the extracted content of a SIF image.

If we could figure out a way to create a sandbox, maybe we could just pack it into a squashfs image.

On the other hand, I'm facing a strange `runInLinuxVM` bug (#224889) while testing the sandbox production.
