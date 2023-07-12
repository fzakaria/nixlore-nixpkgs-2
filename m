From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buck2: init at unstable-2023-07-11
Date: Wed, 12 Jul 2023 21:49:38 +0000
Message-ID: <243148.c1633255461@nixpkgs.nixlore.dev>
In-Reply-To: <243148@nixpkgs.nixlore.dev>
References: <243148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243148#issuecomment-1633255461
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that we could drop the dynamic `glibc` binary in the `aarch64-linux` case because there's a `-musl` variant; but apparently the `x86_64-linux` static musl build is broken. Once that's fixed we can migrate both of them and drop the patchelfHook.
