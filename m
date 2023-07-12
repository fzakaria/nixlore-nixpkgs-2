From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.setupCudaHook: init
Date: Wed, 12 Jul 2023 18:56:15 +0000
Message-ID: <233581.c1633049903@nixpkgs.nixlore.dev>
In-Reply-To: <233581@nixpkgs.nixlore.dev>
References: <233581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233581#issuecomment-1633049903
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] OpenSfM failure [isn't new](https://hercules-ci.com/accounts/github/SomeoneSerge/derivations/%2Fnix%2Fstore%2Fhl1c17x25havy8bxs07h0dzzjf83rxk5-python3.10-OpenSfM-unstable-2022-03-10.drv/log?via-job=291d8141-1d2c-4d31-86ab-ca7d6ca4bb6e)
- [x] OpenMVS [isn't new](https://hercules-ci.com/accounts/github/SomeoneSerge/derivations/%2Fnix%2Fstore%2Fd87sycb3qbcf895i8qn7836n3l8dxiv1-openmvs-2.1.0.drv/log?via-job=7eb50cd0-db49-4659-885c-99853472c8d4)
- [x] Torchaudio [isn't new](https://hercules-ci.com/accounts/github/SomeoneSerge/derivations/%2Fnix%2Fstore%2Fsbn1m1bdikcg9mzi3zk1kskl9ra6pn6b-python3.10-torchaudio-2.0.2.drv/log?via-job=7eb50cd0-db49-4659-885c-99853472c8d4), but also I have local commits that migrate torch to FindCUDAToolkit.cmake with redist packages, and these changes apparently fix torchaudio too
