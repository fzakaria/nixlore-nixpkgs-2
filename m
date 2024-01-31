From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcpcd: change files after patching; nixos/dhcpcd: link dhcpcd.conf to /etc/ to fix dhcpcd -k
Date: Wed, 31 Jan 2024 15:43:10 +0000
Message-ID: <226532.c1919370691@nixpkgs.nixlore.dev>
In-Reply-To: <226532@nixpkgs.nixlore.dev>
References: <226532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226532#issuecomment-1919370691
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is the reason the nixos manual build timed out, tbh it should be disabled on `staging`

```shell
nom build github:nixos/nixpkgs/refs/pull/226532/merge#htmlDocs.nixosManual
```

![image](https://github.com/NixOS/nixpkgs/assets/140964/15c28947-f167-465c-8183-d1a401e20dd8)


LGTM
