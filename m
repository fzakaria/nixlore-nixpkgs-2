From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: init at 1.0.0
Date: Thu, 08 Jun 2023 16:36:09 +0000
Message-ID: <236675.c1583004347@nixpkgs.nixlore.dev>
In-Reply-To: <236675@nixpkgs.nixlore.dev>
References: <236675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236675#issuecomment-1583004347
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are still failing in the sandbox when it tried to create a `nix::EvalState`, and I have no idea about this

```
C++ exception with description "error: creating directory '/nix/var': Permission denied" thrown in the test body.
```
