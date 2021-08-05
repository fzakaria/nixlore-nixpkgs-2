From: "ntdef" <ntdef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Thu, 05 Aug 2021 16:52:40 +0000
Message-ID: <123046.c893611217@nixpkgs.nixlore.dev>
In-Reply-To: <123046@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#issuecomment-893611217
X-GitHub-Login: ntdef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also very much like to see this get merged! I've had a difficult time trying to incorporate this package into my NixOS. 

For what it's worth, I've tried to run `nix build` on this package, and the tests are failing for me. I ran:

``` sh
nix build 'github:Flakebi/nixpkgs/32095dd69ca8af3fd55e2224b60e21a0ae074a8a#paperless-ng'
```

And I get:

``` txt
[ntdef@nixos ~]$ nix build github:Flakebi/nixpkgs/32095dd69ca8af3fd55e2224b60e21a0ae074a8a#paperless-ng 
error: builder for '/nix/store/y4nnyrqzf98i5qs1mlnmgwxycd1a8ik0-paperless-ng-1.4.5.drv' failed with exit code 1;
       last 10 log lines:
       > =========================== short test summary info ============================
       > FAILED documents/tests/test_management_consumer.py::TestConsumerPolling::test_slow_write_pdf
       > FAILED documents/tests/test_management_consumer.py::TestConsumerRecursivePolling::test_slow_write_pdf
       >
       > Results (97.77s):
       >      427 passed
       >        2 failed
       >          - documents/tests/test_management_consumer.py:134 TestConsumerPolling.test_slow_write_pdf
       >          - documents/tests/test_management_consumer.py:134 TestConsumerRecursivePolling.test_slow_write_pdf
       >        2 skipped
       For full logs, run 'nix log /nix/store/y4nnyrqzf98i5qs1mlnmgwxycd1a8ik0-paperless-ng-1.4.5.drv'.
```
Here are the full logs:
[log.txt](https://github.com/NixOS/nixpkgs/files/6940353/log.txt)
