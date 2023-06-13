From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtkeychain: 0.12.0 -> 0.14.1
Date: Tue, 13 Jun 2023 20:14:39 +0000
Message-ID: <237566.c1589963768@nixpkgs.nixlore.dev>
In-Reply-To: <237566@nixpkgs.nixlore.dev>
References: <237566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237566#issuecomment-1589963768
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it looks like it's a problem with PDAL using some x86 extension that the machine I was building on does not support:

```
-- Found PDAL: /nix/store/j897bs54lnvnxmak74m0rd4r6ava307d-pdal-2.5.4/lib/libpdalcpp.so;/nix/store/j897bs54lnvnxmak74m0rd4r6ava307d-pdal-2.5.4/lib/libpdal_util.so (Process terminated due to: Illegal instruction.Process terminated due to: Illegal instruction.Process terminated due to: Illegal instruction)
```

I did manage to build `qgis`, because that was scheduled on a different machine.
