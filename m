From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2021.2.3 -> 2021.3.0
Date: Sat, 06 Mar 2021 05:35:24 +0000
Message-ID: <115016.c791877695@nixpkgs.nixlore.dev>
In-Reply-To: <115016@nixpkgs.nixlore.dev>
References: <115016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115016#issuecomment-791877695
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ========== 6904 passed, 5 skipped, 3251 warnings in 340.45s (0:05:40) ==========

The `esphome` component seriously needs to get their warnings in order. Several instances like these:

```
../../nix/store/nzcla6pyq2ngiacm6vzaj6m7siblhvg4-python3.8-aioesphomeapi-2.6.5/lib/python3.8/site-packages/aioesphomeapi/api_options_pb2.py:19: 32 warnings
  /nix/store/nzcla6pyq2ngiacm6vzaj6m7siblhvg4-python3.8-aioesphomeapi-2.6.5/lib/python3.8/site-packages/aioesphomeapi/api_options_pb2.py:19: DeprecationWarning: Call to deprecated create function FileDescriptor(). Note: Create unlinked descriptors is going to go away. Please use get/find descriptors from generated code or query the descriptor_pool.
    DESCRIPTOR = _descriptor.FileDescriptor(
```
