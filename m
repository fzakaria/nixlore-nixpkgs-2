From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Build `pulumi` binary and packages from source
Date: Thu, 20 Oct 2022 20:53:43 +0000
Message-ID: <196945.c1286137392@nixpkgs.nixlore.dev>
In-Reply-To: <196945@nixpkgs.nixlore.dev>
References: <196945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196945#issuecomment-1286137392
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `pulumi` tests are failing for me on linux, I think because they're timing out after 10 minutes:

```
panic: test timed out after 10m0s
```
