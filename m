From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu-vm: support TPM usecases
Date: Sat, 22 Jul 2023 14:22:25 +0000
Message-ID: <229035.c1646594891@nixpkgs.nixlore.dev>
In-Reply-To: <229035@nixpkgs.nixlore.dev>
References: <229035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229035#issuecomment-1646594891
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've made it so that the implementation is entirely in `qemu-vm.nix`, and I've updated a couple more tests to use it.
> 
> Question at the moment: In my testing, `qemu` does reliably shut down the TPM itself. So I don't have any code to ensure the `swtpm` process is exited. Is this acceptable? Or do we need to do something about it?

I think it's okay for now, I just hope swtpm cannot enter into an uninterruptible sleep mode or something.
