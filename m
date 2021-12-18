From: "babbaj" <babbaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add -device virtio-keyboard to opts
Date: Sat, 18 Dec 2021 20:31:24 +0000
Message-ID: <149936.c997280914@nixpkgs.nixlore.dev>
In-Reply-To: <149936@nixpkgs.nixlore.dev>
References: <149936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149936#issuecomment-997280914
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason this causes X11 to fail with the nvidia driver
```
[     9.011] (EE) No devices detected.
[     9.011] (EE)
Fatal server error:
[     9.011] (EE) no screens found(EE)
[     9.011] (EE)
```
