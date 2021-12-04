From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sgx-psw: init package and module
Date: Sat, 04 Dec 2021 22:46:02 +0000
Message-ID: <148593.c986104167@nixpkgs.nixlore.dev>
In-Reply-To: <148593@nixpkgs.nixlore.dev>
References: <148593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148593#issuecomment-986104167
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```ShellSession
# nix develop "github:yaxitech/nix-linux-sgx/sgxs-tools" --command "sgx-detect"
SGX_SDK         = /nix/store/m3sna34srcj8s2q98kcz43aly57wxynk-sgx-sdk-2.14.100.2
SGX_PSW         = /nix/store/17zbdsmmc1w11maxqbhff4i6wc7bn5ck-sgx-psw-2.14.100.2
LD_LIBRARY_PATH = /nix/store/17zbdsmmc1w11maxqbhff4i6wc7bn5ck-sgx-psw-2.14.100.2/lib:/nix/store/m3sna34srcj8s2q98kcz43aly57wxynk-sgx-sdk-2.14.100.2/lib
Detecting SGX, this may take a minute...
✔  SGX instruction set
  ✔  CPU support
  ✔  CPU configuration
  ✔  Enclave attributes
  ✔  Enclave Page Cache
  SGX features
    ✘  SGX2  ✘  EXINFO  ✘  ENCLV  ✘  OVERSUB  ✘  KSS
    Total EPC size: 93.5MiB
✔  Flexible launch control
  ✔  CPU support
  ？ CPU configuration
  ✔  Able to launch production mode enclave
✔  SGX system software
  ✔  SGX kernel device (/dev/sgx/enclave)
  ✔  libsgx_enclave_common
  ✔  AESM service
  ✔  Able to launch enclaves
    ✔  Debug mode
    ✔  Production mode
    ✔  Production mode (Intel whitelisted)

You're all set to start running SGX programs!
```
