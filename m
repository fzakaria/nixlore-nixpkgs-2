From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable X86_SGX{_KVM} on x86_64 only
Date: Thu, 06 Jan 2022 13:32:20 +0000
Message-ID: <153525.c1006595380@nixpkgs.nixlore.dev>
In-Reply-To: <153525@nixpkgs.nixlore.dev>
References: <153525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153525#issuecomment-1006595380
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had default 5.15 linux in master for a while but that was reverted to 5.10 for the time being (for different reasons and never made it to channels), so I assume that's why.

`pkgsi686Linux.linux_5_15` still fails for me on latest master, with the BTF error.
