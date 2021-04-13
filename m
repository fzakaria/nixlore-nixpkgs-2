From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Tue, 13 Apr 2021 08:37:42 +0000
Message-ID: <116365.c818558307@nixpkgs.nixlore.dev>
In-Reply-To: <116365@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#issuecomment-818558307
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not dug the problem yet, but I picked https://trac.sagemath.org/ticket/31592 (included in 9.3rc3) for testing.

Update: It still fails with `**** Error: non-zero exit status of system call: 'echo '$' | ../Singular/Singular  -teqr12345678 --no-rc ./examples/zeroRadical.sing > ./examples/zeroRadical.res': Inappropriate ioctl for device`.
