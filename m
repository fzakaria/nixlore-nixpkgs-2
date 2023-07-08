From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.setupCudaHook: init
Date: Sat, 08 Jul 2023 14:00:44 +0000
Message-ID: <233581.c1627312759@nixpkgs.nixlore.dev>
In-Reply-To: <233581@nixpkgs.nixlore.dev>
References: <233581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233581#issuecomment-1627312759
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] From what I understand, things mostly work...
- [ ] ...except for when cuda-unaware software (e.g. opensfm, openmvs) uses a third-party library (notably opencv) through cmake. 
- [ ] Torchaudio uses `cudaPackages.cudatoolkit` and `FindCUDAToolkit.cmake`, and it fails
