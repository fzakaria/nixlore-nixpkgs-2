From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlohmann_json: apply patch for pkg-config path
Date: Tue, 30 Mar 2021 17:14:16 +0000
Message-ID: <117986.c810433603@nixpkgs.nixlore.dev>
In-Reply-To: <117986@nixpkgs.nixlore.dev>
References: <117986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117986#issuecomment-810433603
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Similarly to what happened with spdlog's update, the build failures noted above are false as it seems.
> 
> Are they false, or just specific to aarch64?

Aish :grimacing: didn't notice that. I'll pay more attention next time. From some reason I can't find the job for these packages on Hydra, both on the website and with hydra-check:

```
$ hydra-check --arch=aarch64-linux python38Packages.qiskit
Build Status for nixpkgs.python38Packages.qiskit.aarch64-linux on unstable
⚠ This job is not a member of the latest evaluation of its jobset. This means it was removed or had an evaluation error.
```
