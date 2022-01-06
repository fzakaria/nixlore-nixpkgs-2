From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable X86_SGX{_KVM} on x86_64 only
Date: Thu, 06 Jan 2022 11:34:15 +0000
Message-ID: <153525.c1006504824@nixpkgs.nixlore.dev>
In-Reply-To: <153525@nixpkgs.nixlore.dev>
References: <153525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153525#issuecomment-1006504824
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about any practical use cases, but at least i686 NixOS tests depend on it in principle AFAIK.

EDIT: also the i686 ISO; generally i686 is primarily used as a self-contained platform, meaning that the standard stuff can all build and run on a system without 64-bit capabilities.
