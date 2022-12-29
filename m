From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spyder crash: ModuleNotFoundError: No module named 'zmq'
Date: Thu, 29 Dec 2022 16:31:05 +0000
Message-ID: <205497.c1367448942@nixpkgs.nixlore.dev>
In-Reply-To: <205497@nixpkgs.nixlore.dev>
References: <205497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205497#issuecomment-1367448942
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same issue happens on NixOS:
```bash
$ nix-env -iA nixos.spyder
$ spyder
Traceback (most recent call last):
  File "/nix/store/icbklw22yrzy7s8k2ai8chkhrvna8pxr-python3.10-spyder-5.4.0/bin/..spyder-wrapped-wrapped", line 6, in <module>
    from spyder.app.start import main
  File "/nix/store/icbklw22yrzy7s8k2ai8chkhrvna8pxr-python3.10-spyder-5.4.0/lib/python3.10/site-packages/spyder/app/start.py", line 42, in <module>
    import zmq
ModuleNotFoundError: No module named 'zmq'
```
`pyzmg` is presnet but not detected by spyder.
