From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2021-12-03
Date: Tue, 21 Dec 2021 20:37:57 +0000
Message-ID: <148396.c999078737@nixpkgs.nixlore.dev>
In-Reply-To: <148396@nixpkgs.nixlore.dev>
References: <148396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148396#issuecomment-999078737
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Three regressions with
```
error: 'TARGET_OS_MAC' is not defined, evaluates to 0 [-Werror,-Wundef-prefix=TARGET_OS_]
#if TARGET_OS_MAC
```
- [x] https://hydra.nixos.org/job/nixpkgs/staging-next/cdk-go.x86_64-darwin
- [x] https://hydra.nixos.org/job/nixpkgs/staging-next/gotop.x86_64-darwin
- [x] https://hydra.nixos.org/job/nixpkgs/staging-next/packer.x86_64-darwin

@toonn, you've touched Libsystem in 84454c32332e39bc84bab576e00c62ac88b3dbe3, could that be relevant?
