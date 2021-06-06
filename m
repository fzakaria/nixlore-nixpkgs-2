From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatbuffers: 1.12.0 -> 2.0.0
Date: Sun, 06 Jun 2021 13:13:36 +0000
Message-ID: <125677.c855397467@nixpkgs.nixlore.dev>
In-Reply-To: <125677@nixpkgs.nixlore.dev>
References: <125677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125677#issuecomment-855397467
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
builder for '/nix/store/02z3ashvrxwy3h78m4d6ihqkilmmcn5d-flatbuffers-1.12.0.drv' failed with exit code 1; last 10 log lines:
  patching file tests/test.cpp
  Hunk #1 succeeded at 3205 (offset -17 lines).
  patching file tests/union_vector/union_vector_generated.h
  applying patch /nix/store/m6rm5vc10a2qjkwjy03l684ack1s5691-44c7a4cf439b0a298720b5a448bcc243a882b0c9.patch
  patching file include/flatbuffers/base.h
  Hunk #1 succeeded at 375 (offset -6 lines).
  Hunk #2 succeeded at 394 (offset -6 lines).
  configuring
  fixing cmake files...
  mkdir: cannot create directory 'build': File exists
```
