From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unicorn: 2.0.0-rc7 -> 2.0.1
Date: Sun, 06 Nov 2022 09:07:22 +0000
Message-ID: <199650.c1304743161@nixpkgs.nixlore.dev>
In-Reply-To: <199650@nixpkgs.nixlore.dev>
References: <199650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199650#issuecomment-1304743161
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Test test_x86_nested_emu_start...                 Test interrupted by signal 10.
Test test_x86_nested_emu_stop...                  Test interrupted by signal 10.
Test test_x86_64_nested_emu_start_error...        Test interrupted by signal 10.
Test test_x86_nested_uc_emu_start_exits...        Test interrupted by signal 10.
```
There are 4 `test_x86` unit tests failing. All other tests are passing. Should we ignore testing on aarch64-darwin?
