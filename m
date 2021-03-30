From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlohmann_json: apply patch for pkg-config path
Date: Tue, 30 Mar 2021 17:17:02 +0000
Message-ID: <117986.c810435432@nixpkgs.nixlore.dev>
In-Reply-To: <117986@nixpkgs.nixlore.dev>
References: <117986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117986#issuecomment-810435432
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did find these hydra jobs now:

```
$ hydra-check --arch=aarch64-linux --channel=master python38Packages.qiskit
Build Status for python38Packages.qiskit.aarch64-linux on master
✖ (Dependency failed) python3.8-qiskit-0.24.1 from 2021-03-30 - https://hydra.nixos.org/build/140418441

Last Builds:
✖ (Dependency failed) python3.8-qiskit-0.24.1 from 2021-03-26 - https://hydra.nixos.org/build/140299143
✖ (Dependency failed) python3.8-qiskit-0.24.0 from 2021-03-26 - https://hydra.nixos.org/build/140238877
✖ (Cancelled) python3.8-qiskit-0.24.0 from 2021-03-25 - https://hydra.nixos.org/build/139956441
✖ (Dependency failed) python3.8-qiskit-0.24.0 from 2021-03-20 - https://hydra.nixos.org/build/139535622
✖ (Dependency failed) python3.8-qiskit-0.24.0 from 2021-03-19 - https://hydra.nixos.org/build/139339204
✖ (Dependency failed) python3.8-qiskit-0.24.0 from 2021-03-13 - https://hydra.nixos.org/build/138956506
✖ (Dependency failed) python3.8-qiskit-0.24.0 from 2021-03-10 - https://hydra.nixos.org/build/138816214
✖ (Dependency failed) python3.8-qiskit-0.24.0 from 2021-03-08 - https://hydra.nixos.org/build/138487900
✖ (Dependency failed) python3.8-qiskit-0.24.0 from 2021-03-08 - https://hydra.nixos.org/build/138460968
```
