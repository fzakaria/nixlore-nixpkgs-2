From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/test-driver: clean up threads correctly
Date: Thu, 21 Oct 2021 18:57:24 +0000
Message-ID: <142207.c948912473@nixpkgs.nixlore.dev>
In-Reply-To: <142207@nixpkgs.nixlore.dev>
References: <142207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142207#issuecomment-948912473
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this made it all better. It now hangs at the end on Hydra. Dump:

```
Thread 0x7FFFF77EB340 (active)
    _shutdown (threading.py:1448)
Thread 0x7FFFF6191640 (active)
    process_serial_output (.nixos-test-driver-wrapped:930)
    run (threading.py:910)
    _bootstrap_inner (threading.py:973)
    _bootstrap (threading.py:930)
```
