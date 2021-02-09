From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-iam-authenticator: 0.4.0 -> 0.5.2
Date: Tue, 09 Feb 2021 07:56:43 +0000
Message-ID: <109015.c775745637@nixpkgs.nixlore.dev>
In-Reply-To: <109015@nixpkgs.nixlore.dev>
References: <109015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109015#issuecomment-775745637
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalbasit good catch, thanks. i'm not a big expert in go software packaging, so i took it from here: https://github.com/kubernetes-sigs/aws-iam-authenticator/blob/master/.goreleaser.yaml#L16.

but i still could not get the version running the cli (sorry i didn't respond earlier, will create new pr no problem):
```console
tools/security/aws-iam-authenticator on  patch-10 ❯ nix-build -E 'with import <nixpkgs> {} ; callPackage ./default.nix {}';
/nix/store/b6q5pb3wdxvl21n5vzwhy9prf929m9a7-aws-iam-authenticator-0.5.2
tools/security/aws-iam-authenticator on  patch-10 ❯ ./result/bin/aws-iam-authenticator version
{"Version":"unversioned"}
tools/security/aws-iam-authenticator on  patch-10 ❯
```
am i doing it wrong?
