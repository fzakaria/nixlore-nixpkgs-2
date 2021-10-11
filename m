From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swtpm not in PATH for libvirtd
Date: Mon, 11 Oct 2021 05:13:59 +0000
Message-ID: <141224.c939688359@nixpkgs.nixlore.dev>
In-Reply-To: <141224@nixpkgs.nixlore.dev>
References: <141224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141224#issuecomment-939688359
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like these are the OVMF build flags needed to support TPM2.
```
-D TPM_ENABLE
-D TPM2_ENABLE
-D TPM2_CONFIG_ENABLE
```
#141115 would be a useful feature here, and it looks like some new flags for OVMF are in demand as well.

In case it isn't clear, my goal here is Windows 11 in a libvirt VM.
