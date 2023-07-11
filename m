From: "n3oney" <n3oney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: remove stdenv pin
Date: Tue, 11 Jul 2023 18:01:14 +0000
Message-ID: <242889.c1631259225@nixpkgs.nixlore.dev>
In-Reply-To: <242889@nixpkgs.nixlore.dev>
References: <242889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242889#issuecomment-1631259225
X-GitHub-Login: n3oney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the mold linker does not work on aarch64 because of the pin, so I feel like this is pretty important

```
error: output '/nix/store/y4fs8c6b76b68a0zfps32av20i0dxhn7-stdenv-linux' is not allowed to refer to the following paths:
         /nix/store/48ry5qji76nak03zagbjfmk96yn3fv8x-libcxx-12.0.1
         /nix/store/75c4gv8201c32n2i1p3dq63x35w9cdyl-libcxxabi-12.0.1
```
