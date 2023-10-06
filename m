From: "DavidTruby" <DavidTruby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Fri, 06 Oct 2023 19:13:37 +0000
Message-ID: <258614.c1751292565@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1751292565
X-GitHub-Login: DavidTruby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right sorry I didn't mean specifically that the system had ran out of RAM, just that the binary had. Which isn't that surprising on a 32 bit architecture where I assume it can only access 4GB ram tops.

For disabling them; those tests are only run when RISCV is built as a target, perhaps we could just disable the RISCV target on AArch32?
