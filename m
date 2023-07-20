From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix ukify (to cross compile)
Date: Thu, 20 Jul 2023 20:53:04 +0000
Message-ID: <244531.c1644590826@nixpkgs.nixlore.dev>
In-Reply-To: <244531@nixpkgs.nixlore.dev>
References: <244531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244531#issuecomment-1644590826
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With my suggestions i get
```
uki> Host arch 'x86_64', EFI arch 'x64'
uki> Traceback (most recent call last):
uki>   File "/nix/store/vkxn4rqxr7pyf5mwrh69d5ikb66vkxv3-systemd-253.5/lib/systemd/.ukify-wrapped", line 788, in <module>
uki>     main()
uki>   File "/nix/store/vkxn4rqxr7pyf5mwrh69d5ikb66vkxv3-systemd-253.5/lib/systemd/.ukify-wrapped", line 783, in main
uki>     check_inputs(opts)
uki>   File "/nix/store/vkxn4rqxr7pyf5mwrh69d5ikb66vkxv3-systemd-253.5/lib/systemd/.ukify-wrapped", line 344, in check_inputs
uki>     value.open().close()
uki>   File "/nix/store/9c03r86hcdn43dm3hsgjirifvyzfkhwh-python3-3.10.12/lib/python3.10/pathlib.py", line 1119, in open
uki>     return self._accessor.open(self, mode, buffering, encoding, errors,
uki> FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/vkxn4rqxr7pyf5mwrh69d5ikb66vkxv3-systemd-253.5/lib/systemd/boot/efi/linuxaa64.efi.stub'
```
