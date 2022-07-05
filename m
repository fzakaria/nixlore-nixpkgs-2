From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allowing NixOS VM's to be run on macOS
Date: Tue, 05 Jul 2022 11:28:27 +0000
Message-ID: <108984.c1174951025@nixpkgs.nixlore.dev>
In-Reply-To: <108984@nixpkgs.nixlore.dev>
References: <108984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1174951025
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates:

* I've rebased the branch on the latest nixpkgs master, applied fixes for #178954
* Rebuilt the example from https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1150149700 and pushed all rebuilt packages to Cachix
* Created pull request for qemu 9p patch: #180221
* Created pull request for NixOS modules changes: #180222

Next steps:

* Get those pull requests merged
* Add a test to Hydra that would run this basic configuration on Darwin platforms for unstable.
