From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python310 is broken on x86_64-darwin
Date: Tue, 18 Jan 2022 08:17:23 +0000
Message-ID: <154120.c1015168089@nixpkgs.nixlore.dev>
In-Reply-To: <154120@nixpkgs.nixlore.dev>
References: <154120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154120#issuecomment-1015168089
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
substituteStream(): WARNING: pattern '-Wl,-stack_size,1000000' doesn't match anything in file 'configure'
```
The option was patched away in #18025 since a long time, but for a completely different reason.
