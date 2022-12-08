From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libclc fails with llvm 14 due to missing header from opencl
Date: Thu, 08 Dec 2022 16:54:26 +0000
Message-ID: <203526.c1343014280@nixpkgs.nixlore.dev>
In-Reply-To: <203526@nixpkgs.nixlore.dev>
References: <203526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203526#issuecomment-1343014280
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I didn't change the libclc version. I only changed the llvm version by doing `llvmPackages = llvmPackages_14` in an overlay.
