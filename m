From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: 2.5.1 -> 2.6.0
Date: Wed, 26 Jan 2022 20:56:21 +0000
Message-ID: <156648.c1022594763@nixpkgs.nixlore.dev>
In-Reply-To: <156648@nixpkgs.nixlore.dev>
References: <156648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156648#issuecomment-1022594763
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact that build fails on aarch64-darwin is known before the merge:

![image](https://user-images.githubusercontent.com/89186/151245073-e4141856-94ce-4d28-9bab-7dc29ae6e2d8.png)

Is it not good enough reason to prevent the merge before the issue is fixed?

Being able to test if yourself is definitely an improvement on that, but knowingly breaking packages doesn't feel right.
